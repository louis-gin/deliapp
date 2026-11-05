import 'package:deliapp/pages/common_widget/app_bar_widget.dart';
import 'package:deliapp/pages/home_page/book_delivery_screen_vm.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BookDeliveryScreen extends ConsumerWidget {
  const BookDeliveryScreen({super.key});

  // int currentStep = 0;

  List<Step> getSteps(List<String> packageType, BookDeliveryState state) => [
    Step(
      state: state.currentStep > 0 ? StepState.complete : StepState.indexed,
      title: Text("Package"),
      content: Column(
        children: [
          Text("Package Type"),
          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            childAspectRatio: 1,
            children: packageType.map((w) {
              return Card(
                child: Padding(
                  padding: EdgeInsetsGeometry.all(2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FaIcon(FontAwesomeIcons.parachuteBox),
                      SizedBox(height: 20),
                      Text(w),
                      Text("(up to 1kg)"),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          Text("Package Weight"),
          Text("Dimensions(cm)"),
        ],
      ),
      isActive: state.currentStep >= 0,
    ),
    Step(
      state: state.currentStep > 1 ? StepState.complete : StepState.indexed,
      title: Text("Address"),
      content: Container(),
      isActive: state.currentStep >= 1,
    ),
    Step(
      state: state.currentStep > 2 ? StepState.complete : StepState.indexed,
      title: Text("Payment"),
      content: Container(),
      isActive: state.currentStep >= 2,
    ),
  ];

  // bool isLastStep = false;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(bookDeliveryProvider);

    return Scaffold(
      appBar: AppBarWidget(title: "Book a Delivery"),
      body: Stepper(
        type: StepperType.horizontal,
        currentStep: state.currentStep,

        // onStepContinue: () => setState(() {
        //   currentStep++;
        // }),
        // onStepCancel: () => setState(() {
        //   currentStep--;
        // }),
        steps: getSteps(state.packageList, state),
        controlsBuilder: (context, details) => Container(
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(bookDeliveryProvider.notifier).nextStep();
                    // set(() {
                    // currentStep++;
                    // isLastStep = 1 == getSteps(state).length - 1;
                    // });
                  },
                  child: Text("Next"),
                ),
              ),
              if (state.currentStep >= 1) ...[
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      ref.read(bookDeliveryProvider.notifier).previousStep();
                      // setState(() {
                      // currentStep--;
                      // isLastStep = 1 == getSteps(state).length - 1;
                      // });
                    },
                    child: Text("Back"),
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
