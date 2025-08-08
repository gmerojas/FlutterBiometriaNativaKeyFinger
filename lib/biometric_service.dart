import 'package:flutter/services.dart';

class BiometricService {
  static const MethodChannel _channel = MethodChannel(
    'com.tu.paquete/biometric',
  );

  // Invocar registerKeyBiometric nativo
  Future<int> registerKeyBiometric() async {
    try {
      final int result = await _channel.invokeMethod('registerKeyBiometric');
      return result;
    } on PlatformException catch (e) {
      // Manejo de error
      print("Error al registrar clave biométrica: ${e.message}");
      return -1; // Código de error personalizado
    }
  }

  // Invocar checkKeyBiometric nativo
  Future<int> checkKeyBiometric() async {
    try {
      final int result = await _channel.invokeMethod('checkKeyBiometric');
      return result;
    } on PlatformException catch (e) {
      print("Error al validar clave biométrica: ${e.message}");
      return -1;
    }
  }
}
