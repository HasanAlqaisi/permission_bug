import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

void main() => runApp(const MaterialApp(home: PermissionBugApp()));

class PermissionBugApp extends StatefulWidget {
  const PermissionBugApp({super.key});

  @override
  State<PermissionBugApp> createState() => _PermissionBugAppState();
}

class _PermissionBugAppState extends State<PermissionBugApp> {
  String _status = 'Unknown';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Status: $_status', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final s = await Permission.location.status;
                setState(() => _status = s.toString());
              },
              child: const Text('Check Status'),
            ),
            ElevatedButton(
              onPressed: () async {
                final s = await Permission.location.request();
                setState(() => _status = s.toString());
              },
              child: const Text('Request Permission'),
            ),
          ],
        ),
      ),
    );
  }
}
