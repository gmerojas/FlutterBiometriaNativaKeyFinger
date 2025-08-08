import 'package:flutter_bio_validar_cambio_bio/biometric_provider/biometric_state.dart';
import 'package:flutter_bio_validar_cambio_bio/biometric_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final biometricProvider =
    StateNotifierProvider<BiometricNotifier, BiometricState>((ref) {
      return BiometricNotifier();
    });

class BiometricNotifier extends StateNotifier<BiometricState> {
  BiometricNotifier() : super(BiometricState.initial());
  final biometricService = BiometricService();

  void checkKeyBiometric() async {
    try {
      state = state.copyWith(code: 0, message1: 'Inicial');
      int checkStatus = await biometricService.checkKeyBiometric();
      print('checkKeyBiometric status: $checkStatus');
      if (checkStatus != 0) {
        state = state.copyWith(code: 0, message1: traducirError(checkStatus));
        return;
      }
      state = state.copyWith(code: 0, message1: 'Success');
    } catch (e) {
      state = state.copyWith(code: 0, message1: 'Error');
    }
  }

  void registerKeyBiometric() async {
    try {
      state = state.copyWith(code: 0, message2: 'Inicial');
      int registerStatus = await biometricService.registerKeyBiometric();
      print('registerKeyBiometric status: $registerStatus');
      if (registerStatus != 0) {
        state = state.copyWith(
          code: 0,
          message2: traducirError(registerStatus),
        );
        return;
      }
      state = state.copyWith(code: 0, message2: 'Success');
    } catch (e) {
      state = state.copyWith(code: 0, message2: 'Error');
    }
  }

  String traducirError(int codeError) {
    String message = 'Error desconocido';
    switch (codeError) {
      case 11:
        message =
            'El dispositivo tiene hardware biométrico, pero el usuario no tiene ningún dato biométrico registrado.';
        break;
      default:
        message = 'Error desconocido: $codeError';
    }
    return message;
  }
}
