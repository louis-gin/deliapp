import 'package:riverpod/riverpod.dart';

// class BookDeliveryScreenVm extends ChangeNotifier {
//   List<String>? _packageList;

//   List<String> get packageList => _packageList ?? [];

//   Future<void> load() async {
//     try {
//       _packageList = ["Dcoument", "Small", "Medium", "Large", "Extra Large"];
//     } finally {
//       notifyListeners();
//     }
//   }
// }

class BookDeliveryScreenVm extends Notifier<BookDeliveryState> {
  @override
  BookDeliveryState build() {
    final packageTypes = ref.watch(packageTypesProvider);

    return BookDeliveryState(packageList: packageTypes);
  }

  void nextStep() {
    if (state.currentStep < 2) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }
}

final packageTypesProvider = Provider<List<String>>((ref) {
  return const ['Document', 'Small', 'Medium', 'Large', 'Extra Large'];
});

final bookDeliveryProvider =
    NotifierProvider.autoDispose<BookDeliveryScreenVm, BookDeliveryState>(
      BookDeliveryScreenVm.new,
    );

class BookDeliveryState {
  const BookDeliveryState({required this.packageList, this.currentStep = 0});

  final List<String> packageList;
  final int currentStep;

  BookDeliveryState copyWith({int? currentStep}) {
    return BookDeliveryState(
      packageList: packageList,
      currentStep: currentStep ?? this.currentStep,
    );
  }
}
