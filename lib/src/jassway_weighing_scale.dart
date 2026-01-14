import 'jassway_weighing_scale_platform_interface.dart';
import 'models/weight_data.dart';
import 'models/scale_status.dart';

/// Main class for interacting with the weighing scale
class JasswayWeighingScale {
  final JasswayWeighingScalePlatform _platform = JasswayWeighingScalePlatform.instance;

  /// Open serial port connection
  Future<bool> open(String commName, int baudRate) {
    return _platform.open(commName, baudRate);
  }

  /// Open USB connection
  Future<bool> openUsb(String deviceString) {
    return _platform.openUsb(deviceString);
  }

  /// Close connection
  Future<bool> close() {
    return _platform.close();
  }

  /// Get weight data as string
  Future<String?> getWeight() {
    return _platform.getWeight();
  }

  /// Zero the scale
  Future<bool> zero({String id = '1234'}) {
    return _platform.zero(id);
  }

  /// Tare the scale
  Future<bool> tare({String id = '1234'}) {
    return _platform.tare(id);
  }

  /// Enumerate USB devices
  Future<List<String>> enumerateUsbDevices() {
    return _platform.enumerateUsbDevices();
  }

  /// Set callback for weight updates
  void setWeightCallback(Function(WeightData)? callback) {
    _platform.setWeightCallback(callback);
  }

  /// Set callback for status updates
  void setStatusCallback(Function(ScaleStatus)? callback) {
    _platform.setStatusCallback(callback);
  }
}

