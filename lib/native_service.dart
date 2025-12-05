import 'package:flutter/services.dart';

class NativeService {
  static const MethodChannel _methodChannel = MethodChannel(
    'com.example.device_info/methods',
  );

  static const BasicMessageChannel<String> _messageChannel =
      BasicMessageChannel<String>(
        'com.example.device_info/messages',
        StringCodec(),
      );

  static Future<Map<String, dynamic>> getDeviceInfo() async {
    final result = await _methodChannel.invokeMethod<Map<dynamic, dynamic>>(
      "getDeviceInfo",
    );

    return Map<String, dynamic>.from(result!);
  }

  static Future<String> sendMessageToNative(String message) async {
    final reply = await _messageChannel.send(message);
    return reply ?? "No Reply";
  }
}
