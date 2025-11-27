import 'package:flutter/material.dart';
import 'package:flutter_embed_unity/flutter_embed_unity.dart';

class UnityFullScreen extends StatelessWidget {
  const UnityFullScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        // ensures Unity takes full screen
        child: EmbedUnity(
          onMessageFromUnity: (msg) {
            debugPrint("UNITY → FLUTTER: $msg");
          },
        ),
      ),
    );
  }
}
