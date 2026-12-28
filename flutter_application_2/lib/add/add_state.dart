enum AddStatus {
  empty,
  notEnoughSymbols,
  success
}

class AddState {
  AddStatus status;
  String message;

  AddState({required this.status, required this.message});

  AddState copyWith({AddStatus? status, String? message}) {
    return AddState(status: status ?? this.status, message: message ?? this.message);
  }
}