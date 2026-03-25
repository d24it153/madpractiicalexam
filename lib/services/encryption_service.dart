import 'package:encrypt/encrypt.dart';

class EncryptionService {
  static final _key = Key.fromUtf8('my32lengthsupersecretnooneknows1'); // 32 chars
  static final _iv = IV.fromLength(16);

  static final _encrypter = Encrypter(AES(_key));

  static String encrypt(String plainText) {
    final encrypted = _encrypter.encrypt(plainText, iv: _iv);
    return encrypted.base64;
  }

  static String decrypt(String encryptedText) {
    return _encrypter.decrypt(Encrypted.fromBase64(encryptedText), iv: _iv);
  }
}
