import 'package:deliapp/domain/model/bookdelivery_state.dart';
import 'package:deliapp/domain/model/delivery.dart';
import 'package:deliapp/domain/model/location.dart';
import 'package:deliapp/presentation/pages/home_page/location_picker_screen.dart';
import 'package:deliapp/presentation/pages/common_widget/app_bar_widget.dart';
import 'package:deliapp/presentation/pages/home_page/book_delivery_screen_vm.dart';
import 'package:deliapp/presentation/routing/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BookDeliveryScreen extends ConsumerWidget {
  const BookDeliveryScreen({super.key});

  Widget _locationField(
    BuildContext context,
    BookDeliveryState state,
    BookDeliveryScreenVm vm,
    BookingField field,
    String label,
  ) {
    final location = state.locations[field];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _field(state, vm, field, label, lines: 2),
        OutlinedButton.icon(
          icon: const Icon(Icons.map_outlined),
          label: Text(
            location == null ? 'Choose $label on map' : 'Change $label pin',
          ),
          onPressed: () async {
            FocusScope.of(context).unfocus();
            final selected = await Navigator.of(context).push<Location>(
              MaterialPageRoute(
                builder: (_) => LocationPickerScreen(
                  title: 'Select $label',
                  address: state.value(field).trim(),
                  initialLocation: location,
                ),
              ),
            );
            if (!context.mounted || selected == null) return;
            vm.selectLocation(field, selected);
          },
        ),
        if (location != null)
          Text(
            'Latitude: ${location.latitude!.toStringAsFixed(6)}, '
            'Longitude: ${location.longitude!.toStringAsFixed(6)}',
          ),
      ],
    );
  }

  Widget _field(
    BookDeliveryState state,
    BookDeliveryScreenVm vm,
    BookingField field,
    String label, {
    bool numeric = false,
    int lines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        key: ValueKey(field),
        initialValue: state.value(field),
        onChanged: (value) => vm.updateField(field, value),
        keyboardType: numeric
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.multiline,
        maxLines: lines,
        decoration: InputDecoration(
          labelText: label,
          errorText: state.errors[field],
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  List<Step> getSteps(
    BookDeliveryState state,
    BookDeliveryScreenVm vm,
    BuildContext context,
  ) => [
    Step(
      state: state.currentStep > 0 ? StepState.complete : StepState.indexed,
      title: const Text('Package'),
      isActive: state.currentStep >= 0,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Package Type'),
          Wrap(
            spacing: 8,
            children: [
              for (var i = 0; i < state.packageList.length; i++)
                ChoiceChip(
                  avatar: const FaIcon(FontAwesomeIcons.parachuteBox, size: 16),
                  label: Text(state.packageList[i]),
                  selected: state.packageType == i,
                  onSelected: (_) => vm.selectPackage(i),
                ),
            ],
          ),
          if (state.packageError != null)
            Text(
              state.packageError!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          _field(
            state,
            vm,
            BookingField.weight,
            'Package weight (kg)',
            numeric: true,
          ),
          const Text('Dimensions (cm)'),
          _field(state, vm, BookingField.length, 'Length (cm)', numeric: true),
          _field(state, vm, BookingField.width, 'Width (cm)', numeric: true),
          _field(state, vm, BookingField.height, 'Height (cm)', numeric: true),
        ],
      ),
    ),
    Step(
      state: state.currentStep > 1 ? StepState.complete : StepState.indexed,
      title: const Text('Address'),
      isActive: state.currentStep >= 1,
      content: Column(
        children: [
          _locationField(
            context,
            state,
            vm,
            BookingField.pickupAddress,
            'Pickup address',
          ),
          _locationField(
            context,
            state,
            vm,
            BookingField.deliveryAddress,
            'Delivery address',
          ),
          _field(
            state,
            vm,
            BookingField.instruction,
            'Delivery instructions (optional)',
            lines: 3,
          ),
        ],
      ),
    ),
    Step(
      title: const Text('Payment'),
      isActive: state.currentStep >= 2,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<PaymentMethod>(
            initialValue: state.paymentMethod,
            decoration: const InputDecoration(labelText: 'Payment method'),
            items: const [
              DropdownMenuItem(
                value: PaymentMethod.cashOnPickup,
                child: Text('Cash on pickup'),
              ),
              DropdownMenuItem(
                value: PaymentMethod.cashOnDelivery,
                child: Text('Cash on delivery'),
              ),
            ],
            onChanged: (value) {
              if (value != null) vm.selectPayment(value);
            },
          ),
          const SizedBox(height: 16),
          const Text(
            'Order summary',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(
            'Package: ${state.packageType == null ? "Not selected" : state.packageList[state.packageType!]}',
          ),
          Text('Weight: ${state.value(BookingField.weight)} kg'),
          Text(
            'Dimensions: ${state.value(BookingField.length)} x ${state.value(BookingField.width)} x ${state.value(BookingField.height)} cm',
          ),
          Text('Pickup: ${state.value(BookingField.pickupAddress)}'),
          Text('Delivery: ${state.value(BookingField.deliveryAddress)}'),
          if (state.value(BookingField.instruction).trim().isNotEmpty)
            Text('Instructions: ${state.value(BookingField.instruction)}'),
          const SizedBox(height: 16),
          Text(
            state.delivery == null
                ? 'Create an order locally to prepare your delivery details.'
                : 'Order created locally. It has not been submitted.',
          ),
        ],
      ),
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(bookDeliveryProvider);
    final vm = ref.read(bookDeliveryProvider.notifier);
    return Scaffold(
      appBar: AppBarWidget(title: 'Book a Delivery', backRoute: AppRoute.home),
      body: Stepper(
        type: StepperType.horizontal,
        currentStep: state.currentStep,
        steps: getSteps(state, vm, context),
        controlsBuilder: (context, details) => Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: state.currentStep == 2
                      ? () {
                          FocusScope.of(context).unfocus();
                          vm.createOrder();
                        }
                      : vm.nextStep,
                  child: Text(state.currentStep == 2 ? 'Create order' : 'Next'),
                ),
              ),
              if (state.currentStep > 0) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: vm.previousStep,
                    child: const Text('Back'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
