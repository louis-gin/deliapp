import 'package:deliapp/domain/model/delivery.dart';
import 'package:deliapp/domain/model/location.dart';
import 'package:deliapp/infrastructure/api_response.dart';
import 'package:deliapp/presentation/pages/home_page/book_delivery_screen_vm.dart';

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
    this.apiResponse,
    this.isLoading = false,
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
  final ApiResponse? apiResponse;
  final bool isLoading;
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
    ApiResponse? apiResponse,
    bool? isLoading,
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
    apiResponse: apiResponse ?? this.apiResponse,
    isLoading: isLoading ?? this.isLoading,
  );
}
