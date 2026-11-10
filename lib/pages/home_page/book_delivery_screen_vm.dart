import 'package:deliapp/model/delivery.dart';
import 'package:deliapp/model/location.dart';
import 'package:deliapp/model/package.dart';
import 'package:riverpod/riverpod.dart';

enum BookingField {
  weight,
  length,
  width,
  height,
  pickupAddress,
  deliveryAddress,
  instruction,
}

// Keep raw input until validation so incomplete decimal input is not lost.
class BookDeliveryState {
  const BookDeliveryState({
    required this.packageList,
    this.currentStep = 0,
    this.packageType,
    this.fields = const {},
    this.errors = const {},
    this.packageError,
    this.paymentMethod = PaymentMethod.cashOnDelivery,
    this.delivery,
    this.locations = const {},
  });

  final List<String> packageList;
  final int currentStep;
  final int? packageType;
  final Map<BookingField, String> fields;
  final Map<BookingField, String> errors;
  final String? packageError;
  final PaymentMethod paymentMethod;
  final Delivery? delivery;
  final Map<BookingField, Location> locations;

  String value(BookingField field) => fields[field] ?? '';

  BookDeliveryState copyWith({
    int? currentStep,
    int? packageType,
    Map<BookingField, String>? fields,
    Map<BookingField, String>? errors,
    String? packageError,
    PaymentMethod? paymentMethod,
    Delivery? order,
    Map<BookingField, Location>? locations,
  }) => BookDeliveryState(
    packageList: packageList,
    currentStep: currentStep ?? this.currentStep,
    packageType: packageType ?? this.packageType,
    fields: fields ?? this.fields,
    errors: errors ?? this.errors,
    packageError: packageError,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    // Any form edit or navigation invalidates the previously prepared order.
    delivery: order,
    locations: locations ?? this.locations,
  );
}

class BookDeliveryScreenVm extends Notifier<BookDeliveryState> {
  @override
  BookDeliveryState build() =>
      BookDeliveryState(packageList: ref.watch(packageTypesProvider));

  void selectPackage(int index) {
    if (index < 0 || index >= state.packageList.length) return;
    state = state.copyWith(packageType: index);
  }

  void updateField(BookingField field, String value) {
    state = state.copyWith(
      fields: Map.unmodifiable({...state.fields, field: value}),
      errors: Map.unmodifiable({...state.errors}..remove(field)),
      packageError: state.packageError,
    );
  }

  void selectPayment(PaymentMethod method) {
    state = state.copyWith(paymentMethod: method);
  }

  void selectLocation(BookingField field, Location location) {
    if (field != BookingField.pickupAddress &&
        field != BookingField.deliveryAddress) {
      throw ArgumentError('Only address fields can have a map location.');
    }
    final latitude = location.latitude;
    final longitude = location.longitude;
    if (latitude == null ||
        longitude == null ||
        !latitude.isFinite ||
        !longitude.isFinite ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      throw ArgumentError('Invalid location coordinates.');
    }
    state = state.copyWith(
      locations: Map.unmodifiable({...state.locations, field: location}),
      packageError: state.packageError,
    );
  }

  bool _validate(int step) {
    final errors = <BookingField, String>{};
    String? packageError;
    if (step == 0) {
      if (state.packageType == null) packageError = 'Select a package type.';
      for (final field in [
        BookingField.weight,
        BookingField.length,
        BookingField.width,
        BookingField.height,
      ]) {
        final value = double.tryParse(state.value(field).trim());
        if (value == null || !value.isFinite || value <= 0) {
          errors[field] = 'Enter a number greater than zero.';
        }
      }
    } else if (step == 1) {
      for (final field in [
        BookingField.pickupAddress,
        BookingField.deliveryAddress,
      ]) {
        if (state.value(field).trim().isEmpty) {
          errors[field] = 'Enter an address.';
        }
      }
    }
    state = state.copyWith(
      errors: Map.unmodifiable(errors),
      packageError: packageError,
    );
    return errors.isEmpty && packageError == null;
  }

  void nextStep() {
    if (state.currentStep < 2 && _validate(state.currentStep)) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(
        currentStep: state.currentStep - 1,
        errors: const {},
      );
    }
  }

  Delivery? createOrder() {
    for (var step = 0; step < 2; step++) {
      if (!_validate(step)) {
        state = state.copyWith(
          currentStep: step,
          packageError: state.packageError,
        );
        return null;
      }
    }
    double number(BookingField field) =>
        double.parse(state.value(field).trim());
    final order = Delivery(
      package: Package(
        packageType: state.packageType!,
        packageWeight: number(BookingField.weight),
        packageDimension: Dimension(
          length: number(BookingField.length),
          width: number(BookingField.width),
          height: number(BookingField.height),
        ),
      ),
      pickupLocation: Location(
        address: state.value(BookingField.pickupAddress).trim(),
        latitude: state.locations[BookingField.pickupAddress]?.latitude,
        longitude: state.locations[BookingField.pickupAddress]?.longitude,
        phoneNumber: "",
      ),
      deliveryLocation: Location(
        address: state.value(BookingField.deliveryAddress).trim(),
        latitude: state.locations[BookingField.deliveryAddress]?.latitude,
        longitude: state.locations[BookingField.deliveryAddress]?.longitude,
        phoneNumber: "",
      ),
      deliveryInstruction: state.value(BookingField.instruction).trim(),
      status: DeliveryStatus.orderPlaced,
      // paymentMethod: state.paymentMethod,
    );
    state = state.copyWith(order: order);
    return order;
  }
}

final packageTypesProvider = Provider<List<String>>((ref) {
  return const ['Document', 'Small', 'Medium', 'Large', 'Extra Large'];
});

final bookDeliveryProvider =
    NotifierProvider.autoDispose<BookDeliveryScreenVm, BookDeliveryState>(
      BookDeliveryScreenVm.new,
    );
