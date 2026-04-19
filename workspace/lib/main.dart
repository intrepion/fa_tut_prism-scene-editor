import 'package:flutter/material.dart';

import 'adapter/prism_scene_editor_page.dart';

void main() {
  runApp(const PrismSceneEditorApp());
}

class PrismSceneEditorApp extends StatelessWidget {
  const PrismSceneEditorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Prism Scene Editor',
      home: PrismSceneEditorPage(),
    );
  }
}
