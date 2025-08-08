package com.example.flutter_bio_validar_cambio_bio

import io.flutter.embedding.android.FlutterActivity

import androidx.annotation.NonNull
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import androidx.biometric.BiometricManager

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.tu.paquete/biometric"  // Usa el namespace que prefieras
    private lateinit var biometricHelper: BiometricHelper

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        biometricHelper = BiometricHelper(this)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            when (call.method) {
                "registerKeyBiometric" -> {
                    val status = biometricHelper.registerKeyBiometric()
                    result.success(status)  // Devuelve Int para Flutter
                }
                "checkKeyBiometric" -> {
                    val status = biometricHelper.checkKeyBiometric()
                    result.success(status)  // Devuelve Int para Flutter
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }
}
