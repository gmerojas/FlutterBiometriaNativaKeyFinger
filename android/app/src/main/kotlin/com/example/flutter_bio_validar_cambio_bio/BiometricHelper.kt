package com.example.flutter_bio_validar_cambio_bio

import android.content.Context
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import androidx.biometric.BiometricManager
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey

class BiometricHelper(private val context: Context) {

    private val keyName = "biometric_key"
    private lateinit var keyStore: KeyStore
    private lateinit var cipher: Cipher

    init {
        keyStore = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
    }

    /**
     * Verifica si biometría está disponible en el dispositivo para autenticación.
     * Retorna un código Int según BiometricManager.
     */
    fun isBiometricAvailable(): Int {
        val biometricManager = BiometricManager.from(context)
        return biometricManager.canAuthenticate()
    }

    /**
     * Verifica si la clave ya existe en el KeyStore.
     */
    private fun isKeyExists(): Boolean {
        return try {
            keyStore.getKey(keyName, null) != null
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Crea la clave en el KeyStore con las características necesarias para
     * autenticación biométrica y cifrado AES CBC PKCS7.
     */
    private fun createKey() {
        try {
            val keyGenerator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore")
            val builder = KeyGenParameterSpec.Builder(
                keyName,
                KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT
            )
                .setBlockModes(KeyProperties.BLOCK_MODE_CBC)
                .setUserAuthenticationRequired(true)
                .setInvalidatedByBiometricEnrollment(true)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_PKCS7)

            keyGenerator.init(builder.build())
            keyGenerator.generateKey()
        } catch (e: Exception) {
        }
    }

    /**
     * Inicializa el Cipher para cifrado AES/CBC/PKCS7 usando la clave en KeyStore.
     * Retorna true si se inicializa correctamente.
     */
    private fun initCipher(): Boolean {
        return try {
            val key = keyStore.getKey(keyName, null) as SecretKey
            cipher = Cipher.getInstance(
                "${KeyProperties.KEY_ALGORITHM_AES}/" +
                        "${KeyProperties.BLOCK_MODE_CBC}/" +
                        KeyProperties.ENCRYPTION_PADDING_PKCS7
            )
            cipher.init(Cipher.ENCRYPT_MODE, key)
            true
        } catch (e: Exception) {
            false
        }
    }

    /**
     * Registra la clave biometric si está disponible. Devuelve código de estado.
     */
    fun registerKeyBiometric(): Int {
        return try {
            val result = isBiometricAvailable()
            if (result == BiometricManager.BIOMETRIC_SUCCESS) {
                createKey()
                0
            } else {
                result
            }
        } catch (e: Exception) {
            99
        }
    }

    /**
     * Verifica si la clave está disponible y el cipher se puede inicializar.
     * Si no existe la clave, la crea.
     * Retorna código de estado (0 éxito).
     */
    fun checkKeyBiometric(): Int {
        return try {
            val result = isBiometricAvailable()
            if (result == BiometricManager.BIOMETRIC_SUCCESS) {
                if (!isKeyExists()) {
                    createKey()
                }
                if (initCipher()) {
                    0
                } else {
                    99
                }
            } else {
                result
            }
        } catch (e: Exception) {
            99
        }
    }
}