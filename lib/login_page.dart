import 'package:flutter/material.dart';
import 'package:flutter_bio_validar_cambio_bio/biometric_provider/biometric_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(biometricProvider.notifier);
    final estado = ref.watch(biometricProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Demo"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
              onPressed: controller.iniciarBiometria,
              child: Text('Iniciar biometria'),
            ),
            Text('Message: ${estado.message}'),
            Text('_counter', style: Theme.of(context).textTheme.headlineMedium),
          ],
        ),
      ),
    );
  }
}
