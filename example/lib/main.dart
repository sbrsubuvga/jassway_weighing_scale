import 'package:flutter/material.dart';
import 'package:jassway_weighing_scale/jassway_weighing_scale.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _scale = JasswayWeighingScale();
  String _status = 'Not connected';
  String _weight = '0.000';
  String _unit = 'kg';
  bool _isConnected = false;
  List<String> _usbDevices = [];
  String? _selectedComPort = 'COM1';
  int _selectedBaudRate = 9600;

  @override
  void initState() {
    super.initState();
    _setupCallbacks();
  }

  void _setupCallbacks() {
    _scale.setWeightCallback((data) {
      setState(() {
        _weight = data.netWeight.toStringAsFixed(data.decimalDigit);
      });
    });

    _scale.setStatusCallback((status) {
      setState(() {
        _status = status.isStable
            ? 'Stable'
            : status.isUnstable
                ? 'Unstable'
                : status.isFault
                    ? 'Fault/Overflow'
                    : 'Unknown';
        _weight = status.formattedWeight;
        _unit = status.unit;
      });
    });
  }

  Future<void> _openConnection() async {
    try {
      final success = await _scale.open(_selectedComPort!, _selectedBaudRate);
      setState(() {
        _isConnected = success;
        _status = success ? 'Connected' : 'Connection failed';
      });
    } catch (e) {
      setState(() {
        _status = 'Error: $e';
      });
    }
  }

  Future<void> _openUsbConnection() async {
    if (_usbDevices.isEmpty) {
      _status = 'No USB devices found';
      return;
    }
    try {
      final success = await _scale.openUsb(_usbDevices.first);
      setState(() {
        _isConnected = success;
        _status = success ? 'USB Connected' : 'USB Connection failed';
      });
    } catch (e) {
      setState(() {
        _status = 'Error: $e';
      });
    }
  }

  Future<void> _closeConnection() async {
    try {
      final success = await _scale.close();
      setState(() {
        _isConnected = !success;
        _status = success ? 'Disconnected' : 'Disconnect failed';
      });
    } catch (e) {
      setState(() {
        _status = 'Error: $e';
      });
    }
  }

  Future<void> _getWeight() async {
    try {
      final weight = await _scale.getWeight();
      setState(() {
        _weight = weight ?? 'N/A';
      });
    } catch (e) {
      setState(() {
        _status = 'Error getting weight: $e';
      });
    }
  }

  Future<void> _zero() async {
    try {
      final success = await _scale.zero();
      setState(() {
        _status = success ? 'Zeroed' : 'Zero failed';
      });
    } catch (e) {
      setState(() {
        _status = 'Error: $e';
      });
    }
  }

  Future<void> _tare() async {
    try {
      final success = await _scale.tare();
      setState(() {
        _status = success ? 'Tared' : 'Tare failed';
      });
    } catch (e) {
      setState(() {
        _status = 'Error: $e';
      });
    }
  }

  Future<void> _enumerateUsbDevices() async {
    try {
      final devices = await _scale.enumerateUsbDevices();
      setState(() {
        _usbDevices = devices;
        _status = 'Found ${devices.length} USB device(s)';
      });
    } catch (e) {
      setState(() {
        _status = 'Error enumerating USB: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Jassway Weighing Scale Demo'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Status display
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Status: $_status',
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _weight,
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _unit,
                        style: const TextStyle(fontSize: 24),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Serial port connection
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Serial Port Connection',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      DropdownButton<String>(
                        value: _selectedComPort,
                        items: List.generate(10, (i) => 'COM${i + 1}')
                            .map((port) => DropdownMenuItem(
                                  value: port,
                                  child: Text(port),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedComPort = value;
                          });
                        },
                      ),
                      const SizedBox(height: 8),
                      DropdownButton<int>(
                        value: _selectedBaudRate,
                        items: [9600, 19200, 38400, 57600, 115200]
                            .map((rate) => DropdownMenuItem(
                                  value: rate,
                                  child: Text(rate.toString()),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedBaudRate = value!;
                          });
                        },
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _isConnected ? null : _openConnection,
                              child: const Text('Open'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _isConnected ? _closeConnection : null,
                              child: const Text('Close'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // USB connection
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'USB Connection',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: _enumerateUsbDevices,
                        child: const Text('Enumerate USB Devices'),
                      ),
                      if (_usbDevices.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        ..._usbDevices.map((device) => Text(device)),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: _isConnected ? null : _openUsbConnection,
                          child: const Text('Open USB'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Scale controls
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Scale Controls',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _isConnected ? _getWeight : null,
                              child: const Text('Get Weight'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _isConnected ? _zero : null,
                              child: const Text('Zero'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _isConnected ? _tare : null,
                              child: const Text('Tare'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

