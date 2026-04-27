import 'dart:io';
import 'package:flutter/material.dart';
import 'package:device_info_plugin/device_info_plugin.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Device Info Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const DeviceInfoPage(),
    );
  }
}

class DeviceInfoPage extends StatefulWidget {
  const DeviceInfoPage({super.key});

  @override
  State<DeviceInfoPage> createState() => _DeviceInfoPageState();
}

class _DeviceInfoPageState extends State<DeviceInfoPage> {
  final _plugin = DeviceInfoPlugin();
  Map<String, String> _infoRows = {};
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDeviceInfo();
  }

  Future<void> _loadDeviceInfo() async {
    try {
      final Map<String, String> rows;

      if (Platform.isAndroid) {
        final info = await _plugin.androidInfo;
        rows = {
          'Model': info.model,
          'Manufacturer': info.manufacturer,
          'Brand': info.brand,
          'Android Version': info.version,
          'SDK Level': info.sdkInt.toString(),
          'Hardware': info.hardware,
          'Board': info.board,
          'Build Type': info.type,
          'Physical Device': info.isPhysicalDevice ? 'Yes' : 'No (Emulator)',
        };
      } else if (Platform.isIOS) {
        final info = await _plugin.iosInfo;
        rows = {
          'Name': info.name,
          'Model': info.model,
          'Localized Model': info.localizedModel,
          'System': info.systemName,
          'OS Version': info.systemVersion,
          'Machine': info.machine,
          'Vendor ID': info.identifierForVendor ?? 'Unavailable',
          'Physical Device': info.isPhysicalDevice ? 'Yes' : 'No (Simulator)',
        };
      } else {
        rows = {'Error': 'Unsupported platform'};
      }

      setState(() {
        _infoRows = rows;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Device Info'),
        backgroundColor: theme.colorScheme.inversePrimary,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'Error: $_error',
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          children: _infoRows.entries.map((entry) {
                            return ListTile(
                              title: Text(
                                entry.key,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                              subtitle: Text(
                                entry.value,
                                style: theme.textTheme.bodyLarge,
                              ),
                              dense: true,
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: () {
                        setState(() => _loading = true);
                        _loadDeviceInfo();
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Refresh'),
                    ),
                  ],
                ),
    );
  }
}
