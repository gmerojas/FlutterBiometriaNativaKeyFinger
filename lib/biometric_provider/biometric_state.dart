class BiometricState {
  final int code;
  final String message;

  BiometricState({required this.code, required this.message});

  BiometricState copyWith({int? code, String? message}) {
    return BiometricState(
      code: code ?? this.code,
      message: message ?? this.message,
    );
  }

  factory BiometricState.initial() {
    return BiometricState(code: 0, message: 'Inicial');
  }
}
