class LocationrouteState {
  bool? isLoading;

  LocationrouteState({this.isLoading = false});

  LocationrouteState copyWith({bool? isLoading}) {
    return LocationrouteState(isLoading: isLoading ?? this.isLoading);
  }
}
