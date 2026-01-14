# Jassway Weighing Scale Flutter Plugin

A Flutter plugin for interfacing with OS2 weighing scales via SensorDll.dll on Windows and native Android implementation.

## Features

- Connect to weighing scale via serial port (Windows)
- Connect to weighing scale via USB (Windows & Android)
- Get weight readings
- Zero and Tare operations
- Real-time weight callbacks
- Status monitoring

## Supported Platforms

- ✅ Windows (via SensorDll.dll)

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  jassway_weighing_scale:
    path: ../jassway_weighing_scale
```

Or if published to pub.dev:

```yaml
dependencies:
  jassway_weighing_scale: ^1.0.0
```

## Windows Setup

1. Copy the appropriate `SensorDll.dll` file to your Windows application directory:
   - For 64-bit: Copy from `OS2_DLL_CN_V2.003/64bit_Sensor.dll/SensorDll.dll`
   - For 32-bit: Copy from `OS2_DLL_CN_V2.003/32bit_Sensor.dll/SensorDll.dll`

2. The DLL should be placed in the same directory as your executable or in the system PATH.

## Usage

### Basic Example

```dart
import 'package:jassway_weighing_scale/jassway_weighing_scale.dart';

final scale = JasswayWeighingScale();

// Open serial port connection
bool connected = await scale.open('COM1', 9600);

// Or open USB connection
bool connected = await scale.openUsb('USB_DEVICE_STRING');

// Set up callbacks for real-time updates
scale.setWeightCallback((WeightData data) {
  print('Net Weight: ${data.netWeight}');
  print('Tare: ${data.tare}');
  print('Gross Weight: ${data.grossWeight}');
});

scale.setStatusCallback((ScaleStatus status) {
  print('Status: ${status.status}');
  print('Weight: ${status.formattedWeight}');
});

// Get weight manually
String? weight = await scale.getWeight();

// Zero the scale
bool success = await scale.zero();

// Tare the scale
bool success = await scale.tare();

// Enumerate USB devices
List<String> devices = await scale.enumerateUsbDevices();

// Close connection
await scale.close();
```

### Complete Example

See the `example/` directory for a complete working example.

## API Reference

### JasswayWeighingScale

#### Methods

- `Future<bool> open(String commName, int baudRate)` - Open serial port connection
- `Future<bool> openUsb(String deviceString)` - Open USB connection
- `Future<bool> close()` - Close connection
- `Future<String?> getWeight()` - Get weight as string
- `Future<bool> zero({String id = '1234'})` - Zero the scale
- `Future<bool> tare({String id = '1234'})` - Tare the scale
- `Future<List<String>> enumerateUsbDevices()` - Enumerate available USB devices
- `void setWeightCallback(Function(WeightData)? callback)` - Set callback for weight updates
- `void setStatusCallback(Function(ScaleStatus)? callback)` - Set callback for status updates

### WeightData

Model containing weight information:
- `double netWeight` - Net weight (after tare)
- `double tare` - Tare weight
- `double grossWeight` - Gross weight (total)
- `int mode` - Weight mode (0: normal, 1: tare, 2: preset tare)
- `int decimalDigit` - Decimal digits
- `int unitChar` - Unit character index
- `int flag` - Status flags

### ScaleStatus

Model containing scale status:
- `String status` - Status: 'F' (fault), 'S' (stable), 'U' (unstable)
- `String sign` - Sign: '+' or '-'
- `String weight` - Weight string
- `String unit` - Unit string
- `int flag` - Flag value
- `bool isStable` - Check if weight is stable
- `bool isUnstable` - Check if weight is unstable
- `bool isFault` - Check if there's a fault
- `String formattedWeight` - Formatted weight string

## Troubleshooting

### Windows

- Ensure `SensorDll.dll` is in the correct location (same directory as executable or in PATH)
- Check that the COM port is not being used by another application
- Verify baud rate matches scale configuration

## License

This plugin is provided as-is. Please refer to the OS2 DLL documentation for licensing information regarding SensorDll.dll.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

