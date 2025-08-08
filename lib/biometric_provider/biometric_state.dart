class BiometricState {
  final int code;
  final String message1;
  final String message2;

  BiometricState({
    required this.code,
    required this.message1,
    required this.message2,
  });

  BiometricState copyWith({int? code, String? message1, String? message2}) {
    return BiometricState(
      code: code ?? this.code,
      message1: message1 ?? this.message1,
      message2: message2 ?? this.message2,
    );
  }

  factory BiometricState.initial() {
    return BiometricState(code: 0, message1: 'Inicial', message2: 'Inicial');
  }
}
