import 'package:flutter_bio_validar_cambio_bio/biometric_provider/biometric_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final biometricProvider =
    StateNotifierProvider<BiometricNotifier, BiometricState>((ref) {
      return BiometricNotifier();
    });

class BiometricNotifier extends StateNotifier<BiometricState> {
  BiometricNotifier() : super(BiometricState.initial());

  void iniciarBiometria() async {
    try {
      state = state.copyWith(code: 0, message: 'Inicial');
      await Future.delayed(const Duration(seconds: 2));
      state = state.copyWith(code: 0, message: 'Success');
    } catch (e) {
      state = state.copyWith(code: 0, message: 'Error');
    }
  }
}
