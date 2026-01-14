import 'package:flutter/services.dart';
import 'models/weight_data.dart';
import 'models/scale_status.dart';

/// Platform interface for weighing scale operations
abstract class JasswayWeighingScalePlatform {
  static JasswayWeighingScalePlatform? _instance;

  static JasswayWeighingScalePlatform get instance {
    return _instance ??= JasswayWeighingScaleMethodChannel();
  }

  /// Open serial port connection
  Future<bool> open(String commName, int baudRate);

  /// Open USB connection
  Future<bool> openUsb(String deviceString);

  /// Close connection
  Future<bool> close();

  /// Get weight data
  Future<String?> getWeight();

  /// Zero the scale
  Future<bool> zero(String id);

  /// Tare the scale
  Future<bool> tare(String id);

  /// Enumerate USB devices
  Future<List<String>> enumerateUsbDevices();

  /// Set callback for weight updates
  void setWeightCallback(Function(WeightData)? callback);

  /// Set callback for IS1 status updates
  void setStatusCallback(Function(ScaleStatus)? callback);
}

/// Method channel implementation
class JasswayWeighingScaleMethodChannel extends JasswayWeighingScalePlatform {
  static const MethodChannel _channel = MethodChannel('jassway_weighing_scale');

  Function(WeightData)? _weightCallback;
  Function(ScaleStatus)? _statusCallback;

  JasswayWeighingScaleMethodChannel() {
    _channel.setMethodCallHandler(_handleMethodCall);
  }

  Future<dynamic> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'onWeightUpdate':
        if (_weightCallback != null) {
          final data = WeightData.fromMap(call.arguments as Map);
          _weightCallback!(data);
        }
        break;
      case 'onStatusUpdate':
        if (_statusCallback != null) {
          final status = ScaleStatus.fromMap(call.arguments as Map);
          _statusCallback!(status);
        }
        break;
    }
  }

  @override
  Future<bool> open(String commName, int baudRate) async {
    try {
      final result = await _channel.invokeMethod<bool>('open', {
        'commName': commName,
        'baudRate': baudRate,
      });
      return result ?? false;
    } catch (e) {
      throw Exception('Failed to open connection: $e');
    }
  }

  @override
  Future<bool> openUsb(String deviceString) async {
    try {
      final result = await _channel.invokeMethod<bool>('openUsb', {
        'deviceString': deviceString,
      });
      return result ?? false;
    } catch (e) {
      throw Exception('Failed to open USB connection: $e');
    }
  }

  @override
  Future<bool> close() async {
    try {
      final result = await _channel.invokeMethod<bool>('close');
      return result ?? false;
    } catch (e) {
      throw Exception('Failed to close connection: $e');
    }
  }

  @override
  Future<String?> getWeight() async {
    try {
      final result = await _channel.invokeMethod<String>('getWeight');
      return result;
    } catch (e) {
      throw Exception('Failed to get weight: $e');
    }
  }

  @override
  Future<bool> zero(String id) async {
    try {
      final result = await _channel.invokeMethod<bool>('zero', {'id': id});
      return result ?? false;
    } catch (e) {
      throw Exception('Failed to zero scale: $e');
    }
  }

  @override
  Future<bool> tare(String id) async {
    try {
      final result = await _channel.invokeMethod<bool>('tare', {'id': id});
      return result ?? false;
    } catch (e) {
      throw Exception('Failed to tare scale: $e');
    }
  }

  @override
  Future<List<String>> enumerateUsbDevices() async {
    try {
      final result = await _channel.invokeMethod<List<dynamic>>('enumerateUsbDevices');
      return result?.map((e) => e.toString()).toList() ?? [];
    } catch (e) {
      throw Exception('Failed to enumerate USB devices: $e');
    }
  }

  @override
  void setWeightCallback(Function(WeightData)? callback) {
    _weightCallback = callback;
    _channel.invokeMethod('setWeightCallback', callback != null);
  }

  @override
  void setStatusCallback(Function(ScaleStatus)? callback) {
    _statusCallback = callback;
    _channel.invokeMethod('setStatusCallback', callback != null);
  }
}

