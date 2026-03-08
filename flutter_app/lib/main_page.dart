import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/io_client.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  String response = "Not Connected";
  String url = "";

  @override
  void initState() {
    super.initState();
    getApiResponse();
  }

  Future<void> getApiResponse() async {
    // Platform-specific URLs:
    // - Android emulator: 10.0.2.2 maps to host machine's localhost
    // - iOS simulator: localhost works directly
    // - Windows/macOS desktop: localhost works directly
    // - Real devices: use your computer's IP address (e.g., 192.168.x.x)
    // Video instruction: Android and iOS use IP address, Windows uses localhost
    // For emulator: Android uses 10.0.2.2, iOS simulator can use localhost
    // For real devices: both Android and iOS need your computer's IP address
    if (Platform.isAndroid || Platform.isIOS) {
      // Use 10.0.2.2 for Android emulator (maps to host localhost)
      // For real devices, replace with your IP (e.g., "https://192.168.1.100:5001/test")
      url = "https://10.0.2.2:5001/test";
    } else if (Platform.isWindows) {
      url = "https://localhost:5001/test";
    } else {
      url = "https://localhost:5001/test";
    }

    try {
      // Create HttpClient that accepts self-signed certificates (dev only!)
      final ioc = HttpClient()
        ..badCertificateCallback = (X509Certificate cert, String host, int port) => true;

      final httpClient = IOClient(ioc);

      final result = await httpClient.get(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
      );

      if (result.statusCode >= 200 && result.statusCode <= 299) {
        setState(() {
          response = result.body;
        });
      }
    } catch (e) {
      setState(() {
        response = "Error: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("API Connection Test"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              response,
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: getApiResponse,
              child: const Text("Retry Connection"),
            ),
          ],
        ),
      ),
    );
  }
}
