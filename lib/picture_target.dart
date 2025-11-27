import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_application_2/unity_fullscreen.dart';

class PictureTarget extends StatefulWidget {
  const PictureTarget({super.key});

  @override
  State<PictureTarget> createState() => _PictureTargetState();
}

class _PictureTargetState extends State<PictureTarget> {
  @override
  void initState() {
    super.initState();
    requestCameraPermission();
  }

  Future<void> requestCameraPermission() async {
    await Permission.camera.request();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AR Memory Frame")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UnityFullScreen()),
            );
          },
          child: const Text("Start AR"),
        ),
      ),
    );
  }
}
