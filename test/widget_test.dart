import 'dart:convert';
import 'package:deliapp/domain/model/item.dart';

import 'package:deliapp/domain/model/order.dart';
import 'package:deliapp/presentation/pages/home_page/book_delivery_screen.dart';
import 'package:deliapp/presentation/pages/home_page/book_delivery_screen_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ProviderContainer container;
  late BookDeliveryScreenVm vm;

  setUp(() {
    container = ProviderContainer();
    container.listen(bookDeliveryProvider, (_, _) {});
    vm = container.read(bookDeliveryProvider.notifier);
  });
  tearDown(() => container.dispose());

  void fillPackage() {
    vm.selectPackage(2);
    vm.updateField(BookingField.weight, '1.25');
    vm.updateField(BookingField.length, '10.5');
    vm.updateField(BookingField.width, '20');
    vm.updateField(BookingField.height, '30');
  }

  test('invalid and non-finite input cannot advance or produce an order', () {
    vm.nextStep();
    expect(container.read(bookDeliveryProvider).currentStep, 0);
    expect(container.read(bookDeliveryProvider).packageError, isNotNull);
    fillPackage();
    for (final value in ['', '0', '-1', 'abc', 'NaN', 'Infinity']) {
      vm.updateField(BookingField.weight, value);
      expect(vm.createOrder(), isNull);
      expect(
        container.read(bookDeliveryProvider).errors[BookingField.weight],
        isNotNull,
      );
    }
    vm.updateField(BookingField.weight, '1.25');
    vm.nextStep();
    vm.updateField(BookingField.pickupAddress, '   ');
    vm.nextStep();
    expect(container.read(bookDeliveryProvider).currentStep, 1);
    expect(vm.createOrder(), isNull);
  });

  test(
    'creates serializable nested order and invalidates it after editing',
    () {
      fillPackage();
      vm.nextStep();
      vm.updateField(BookingField.pickupAddress, '  Pickup road  ');
      vm.updateField(BookingField.deliveryAddress, 'Delivery road');
      vm.updateField(BookingField.instruction, ' Call first ');
      vm.nextStep();
      vm.selectPayment(PaymentMethod.cashOnPickup);
      final order = vm.createOrder()!;
      expect(container.read(bookDeliveryProvider).order, same(order));
      expect(jsonDecode(jsonEncode(order.toJson())), {
        'packageType': 2,
        'packageWeight': 1.25,
        'packageDimension': {'length': 10.5, 'width': 20.0, 'height': 30.0},
        'pickupLocation': {'address': 'Pickup road'},
        'deliveryLocation': {'address': 'Delivery road'},
        'deliveryInstruction': 'Call first',
        'paymentMethod': 'cashOnPickup',
      });
      vm.previousStep();
      expect(
        container.read(bookDeliveryProvider).value(BookingField.weight),
        '1.25',
      );
      vm.updateField(BookingField.deliveryAddress, 'New address');
      expect(container.read(bookDeliveryProvider).order, isNull);
      expect(vm.createOrder()!.deliveryLocation.address, 'New address');
      expect(order.deliveryLocation.address, 'Delivery road');
    },
  );

  testWidgets('booking inputs stay bound across steps and create an order', (
    tester,
  ) async {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(home: BookDeliveryScreen()),
      ),
    );

    Future<void> enter(BookingField field, String value) async {
      final finder = find.byKey(ValueKey(field));
      await tester.ensureVisible(finder);
      await tester.enterText(finder, value);
      await tester.pumpAndSettle();
    }

    Future<void> tap(String text) async {
      final finder = find.text(text);
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    await tap('Small');
    await enter(BookingField.weight, '2.5');
    await enter(BookingField.length, '10');
    await enter(BookingField.width, '20');
    await enter(BookingField.height, '30');
    await tap('Next');
    await enter(BookingField.pickupAddress, 'Pickup');
    await enter(BookingField.deliveryAddress, 'Destination');
    vm.selectLocation(
      BookingField.pickupAddress,
      const Location(address: 'Pickup', latitude: 16.8661, longitude: 96.1951),
    );
    vm.selectLocation(
      BookingField.deliveryAddress,
      const Location(address: 'Destination', latitude: 16.8, longitude: 96.2),
    );
    await tester.pumpAndSettle();
    expect(
      find.text('Latitude: 16.866100, Longitude: 96.195100'),
      findsOneWidget,
    );
    await enter(BookingField.instruction, 'Ring bell');
    await tap('Back');
    expect(
      tester
          .widget<TextFormField>(
            find.byKey(const ValueKey(BookingField.weight)),
          )
          .initialValue,
      '2.5',
    );
    await tap('Next');
    await tap('Next');
    await tap('Create order');
    final order = container.read(bookDeliveryProvider).order!;
    expect(order.packageType, 1);
    expect(order.packageWeight, 2.5);
    expect(order.pickupLocation.address, 'Pickup');
    expect(order.pickupLocation.latitude, 16.8661);
    expect(order.pickupLocation.longitude, 96.1951);
    expect(order.deliveryLocation.latitude, 16.8);
    expect(order.deliveryLocation.longitude, 96.2);
    expect(order.deliveryLocation.address, 'Destination');
    expect(order.deliveryInstruction, 'Ring bell');
    expect(
      find.text('Order created locally. It has not been submitted.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  test(
    'map selections serialize independently and invalidate prepared orders',
    () {
      fillPackage();
      vm.updateField(BookingField.pickupAddress, 'Pickup');
      vm.updateField(BookingField.deliveryAddress, 'Delivery');
      vm.selectLocation(
        BookingField.pickupAddress,
        const Location(address: '', latitude: 16.8, longitude: 96.1),
      );
      vm.selectLocation(
        BookingField.deliveryAddress,
        const Location(address: '', latitude: 17, longitude: 97),
      );
      final original = vm.createOrder()!;
      expect(original.toJson()['pickupLocation'], {
        'address': 'Pickup',
        'latitude': 16.8,
        'longitude': 96.1,
      });
      vm.selectLocation(
        BookingField.pickupAddress,
        const Location(address: '', latitude: 0, longitude: 0),
      );
      expect(container.read(bookDeliveryProvider).order, isNull);
      vm.updateField(BookingField.pickupAddress, 'Pickup, floor 2');
      final updated = vm.createOrder()!;
      expect(updated.pickupLocation.latitude, 0);
      expect(updated.pickupLocation.longitude, 0);
      expect(updated.pickupLocation.address, 'Pickup, floor 2');
      expect(updated.deliveryLocation.latitude, 17);
      expect(updated.deliveryLocation.longitude, 97);
      expect(original.pickupLocation.latitude, 16.8);
      for (final latitude in [double.nan, double.infinity, -91.0, 91.0]) {
        expect(
          () => vm.selectLocation(
            BookingField.pickupAddress,
            Location(address: '', latitude: latitude, longitude: 96),
          ),
          throwsArgumentError,
        );
      }
      expect(
        () => vm.selectLocation(
          BookingField.deliveryAddress,
          const Location(address: '', latitude: 16, longitude: 181),
        ),
        throwsArgumentError,
      );
      expect(
        () => vm.selectLocation(
          BookingField.weight,
          const Location(address: '', latitude: 16, longitude: 96),
        ),
        throwsArgumentError,
      );
    },
  );
}
