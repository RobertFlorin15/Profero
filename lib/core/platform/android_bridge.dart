import 'dart:async';
import 'package:flutter/services.dart';
import 'package:profero/core/constants/language_catalog.dart';

class IncomingSharePayload {
  const IncomingSharePayload({
    required this.type,
    this.text,
    this.fileName,
    this.mimeType,
    this.content,
  });

  final String type; // 'text' | 'file'
  final String? text;
  final String? fileName;
  final String? mimeType;
  final String? content;

  String get body => (type == 'file' ? content : text) ?? '';

  factory IncomingSharePayload.fromMap(Map<Object?, Object?> map) {
    return IncomingSharePayload(
      type: (map['type'] ?? 'text').toString(),
      text: map['text']?.toString(),
      fileName: map['fileName']?.toString(),
      mimeType: map['mimeType']?.toString(),
      content: map['content']?.toString(),
    );
  }
}

/// Thin wrapper over the native Kotlin MethodChannel.
/// Gracefully degrades to no-ops in unit/widget tests or non-Android environments.
class AndroidBridge {
  AndroidBridge({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel('com.profero.app/platform') {
    _channel.setMethodCallHandler(_handleCall);
  }

  final MethodChannel _channel;
  final StreamController<IncomingSharePayload> _shareController =
      StreamController<IncomingSharePayload>.broadcast();

  Stream<IncomingSharePayload> get onShareReceived => _shareController.stream;

  Future<void> _handleCall(MethodCall call) async {
    if (call.method == 'onShareReceived' && call.arguments is Map) {
      final payload = IncomingSharePayload.fromMap(
        call.arguments as Map<Object?, Object?>,
      );
      if (payload.body.trim().isNotEmpty) {
        _shareController.add(payload);
      }
    }
  }

  Future<IncomingSharePayload?> getInitialShare() async {
    try {
      final raw = await _channel.invokeMethod<Map<Object?, Object?>>(
        'getInitialShare',
      );
      if (raw == null) return null;
      final payload = IncomingSharePayload.fromMap(raw);
      return payload.body.trim().isEmpty ? null : payload;
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Checks MIME metadata only so Android 12+ does not show a paste toast
  /// when the clipboard is empty or contains non-text content.
  Future<bool> hasPlainTextClipboard() async {
    try {
      final result = await _channel.invokeMethod<bool>('hasPlainTextClipboard');
      return result ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> openLlmApp(PreferredLlm llm) async {
    try {
      final ok = await _channel.invokeMethod<bool>(
        'openLlmApp',
        {'provider': llm.dbValue},
      );
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> openGemini() => openLlmApp(PreferredLlm.gemini);

  void dispose() {
    _shareController.close();
  }
}
