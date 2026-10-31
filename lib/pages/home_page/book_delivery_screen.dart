import 'package:deliapp/pages/common_widget/app_bar_widget.dart';
import 'package:flutter/material.dart';

class BookDeliveryScreen extends StatefulWidget {
  const BookDeliveryScreen({super.key});

  @override
  State<BookDeliveryScreen> createState() => _BookDeliveryScreenState();
}

class _BookDeliveryScreenState extends State<BookDeliveryScreen> {
  int currentStep = 0;

  List<Step> getSteps() => [
    Step(
      state: currentStep > 0 ? StepState.complete : StepState.indexed,
      title: Text("Package"),
      content: Column(
        children: [
          Text("Package Type"),
          GridView.count(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 2,
            children: [
              Card(child: Text("Box")),
              Card(child: Text("Box 2")),
              Card(child: Text("Box 3")),
            ],
          ),
          Text("Package Weight"),
          Text("Dimensions(cm)"),
        ],
      ),
      isActive: currentStep >= 0,
    ),
    Step(
      state: currentStep > 1 ? StepState.complete : StepState.indexed,
      title: Text("Address"),
      content: Container(),
      isActive: currentStep >= 1,
    ),
    Step(
      state: currentStep > 2 ? StepState.complete : StepState.indexed,
      title: Text("Payment"),
      content: Container(),
      isActive: currentStep >= 2,
    ),
  ];

  bool isLastStep = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(title: "Book a Delivery"),
      body: Stepper(
        type: StepperType.horizontal,
        currentStep: currentStep,

        // onStepContinue: () => setState(() {
        //   currentStep++;
        // }),
        // onStepCancel: () => setState(() {
        //   currentStep--;
        // }),
        steps: getSteps(),
        controlsBuilder: (context, details) => Container(
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      currentStep++;
                      isLastStep = currentStep == getSteps().length - 1;
                    });
                  },
                  child: Text("Next"),
                ),
              ),
              if (currentStep >= 1) ...[
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        currentStep--;
                        isLastStep = currentStep == getSteps().length - 1;
                      });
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
