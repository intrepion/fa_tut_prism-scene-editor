# Adapter

### 1. Red: Add The Prism Scene Editor Page Test

Create the widget test file:

```bash
mkdir -p workspace/test/adapter
touch workspace/test/adapter/prism_scene_editor_page_test.dart
just format
git add --all
git commit --message 'touch workspace/test/adapter/prism_scene_editor_page_test.dart'
```

Put this exact content in `workspace/test/adapter/prism_scene_editor_page_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_scene_editor/adapter/prism_scene_editor_page.dart';

void main() {
  testWidgets('edits the live scene and keeps the preview in sync', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: PrismSceneEditorPage()),
    );
    await tester.pumpAndSettle();

    expect(find.text('cereal-box-sheet / 240 x 360 x 90 / 35 / -20 / 1.0'), findsOneWidget);
    expect(find.byKey(const Key('preview-front')), findsOneWidget);

    await tester.enterText(find.byKey(const Key('width-input')), '300');
    await tester.pump();

    expect(find.textContaining('"width":300'), findsOneWidget);

    await tester.tap(find.byKey(const Key('zoom-in')));
    await tester.pumpAndSettle();

    expect(find.text('cereal-box-sheet / 300 x 360 x 90 / 35 / -20 / 1.2'), findsOneWidget);
  });
}
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "1. Red: Add The Prism Scene Editor Page Test"
```

### 2. Green: Build The Prism Scene Editor Page

Create the page production file:

```bash
mkdir -p workspace/lib/adapter
touch workspace/lib/adapter/prism_scene_editor_page.dart
just format
git add --all
git commit --message 'touch workspace/lib/adapter/prism_scene_editor_page.dart'
```

Put this exact content in `workspace/lib/adapter/prism_scene_editor_page.dart`:

```dart
import 'package:flutter/material.dart';

import '../code/prism_scene_editor_service.dart';
import '../contracts/prism_scene.dart';

class PrismSceneEditorPage extends StatefulWidget {
  const PrismSceneEditorPage({super.key});

  @override
  State<PrismSceneEditorPage> createState() => _PrismSceneEditorPageState();
}

class _PrismSceneEditorPageState extends State<PrismSceneEditorPage> {
  late PrismScene _scene;
  late final TextEditingController _widthController;
  late final TextEditingController _heightController;
  late final TextEditingController _depthController;

  @override
  void initState() {
    super.initState();
    _scene = buildDefaultPrismScene();
    _widthController = TextEditingController(
      text: _scene.prismDimensions.width.toString(),
    );
    _heightController = TextEditingController(
      text: _scene.prismDimensions.height.toString(),
    );
    _depthController = TextEditingController(
      text: _scene.prismDimensions.depth.toString(),
    );
  }

  @override
  void dispose() {
    _widthController.dispose();
    _heightController.dispose();
    _depthController.dispose();
    super.dispose();
  }

  void _updateDimensions() {
    setState(() {
      _scene = updatePrismSceneDimensions(
        _scene,
        width: int.tryParse(_widthController.text) ?? _scene.prismDimensions.width,
        height: int.tryParse(_heightController.text) ?? _scene.prismDimensions.height,
        depth: int.tryParse(_depthController.text) ?? _scene.prismDimensions.depth,
      );
    });
  }

  void _updateCamera({
    double? yawDegrees,
    double? pitchDegrees,
    double? zoom,
  }) {
    setState(() {
      _scene = updatePrismSceneCamera(
        _scene,
        yawDegrees: yawDegrees ?? _scene.camera.yawDegrees,
        pitchDegrees: pitchDegrees ?? _scene.camera.pitchDegrees,
        zoom: zoom ?? _scene.camera.zoom,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final sceneSummary =
        '${_scene.imageId} / '
        '${_scene.prismDimensions.width} x '
        '${_scene.prismDimensions.height} x '
        '${_scene.prismDimensions.depth} / '
        '${_scene.camera.yawDegrees.toStringAsFixed(0)} / '
        '${_scene.camera.pitchDegrees.toStringAsFixed(0)} / '
        '${_scene.camera.zoom.toStringAsFixed(1)}';

    return Scaffold(
      appBar: AppBar(title: const Text('Prism Scene Editor')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(sceneSummary),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('width-input'),
                    controller: _widthController,
                    decoration: const InputDecoration(labelText: 'Width'),
                    keyboardType: TextInputType.number,
                    onChanged: (_) => _updateDimensions(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    key: const Key('height-input'),
                    controller: _heightController,
                    decoration: const InputDecoration(labelText: 'Height'),
                    keyboardType: TextInputType.number,
                    onChanged: (_) => _updateDimensions(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    key: const Key('depth-input'),
                    controller: _depthController,
                    decoration: const InputDecoration(labelText: 'Depth'),
                    keyboardType: TextInputType.number,
                    onChanged: (_) => _updateDimensions(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  key: const Key('rotate-right'),
                  onPressed: () => _updateCamera(
                    yawDegrees: _scene.camera.yawDegrees + 10,
                  ),
                  child: const Text('Rotate'),
                ),
                ElevatedButton(
                  key: const Key('zoom-in'),
                  onPressed: () => _updateCamera(
                    zoom: _scene.camera.zoom + 0.2,
                  ),
                  child: const Text('Zoom in'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Stack(
                      children: [
                        if (_scene.faceSelectionMap['front'] != null)
                          Positioned(
                            left: 120,
                            top: 120,
                            child: _PreviewFace(
                              key: const Key('preview-front'),
                              label: 'front',
                              width: _scene.prismDimensions.width / 2,
                              height: _scene.prismDimensions.height / 2,
                              color: const Color(0xFFE58F65),
                            ),
                          ),
                        if (_scene.faceSelectionMap['right'] != null)
                          Positioned(
                            left: 240,
                            top: 140,
                            child: _PreviewFace(
                              key: const Key('preview-right'),
                              label: 'right',
                              width: _scene.prismDimensions.depth / 2,
                              height: _scene.prismDimensions.height / 2,
                              color: const Color(0xFF83B2D8),
                            ),
                          ),
                        if (_scene.faceSelectionMap['top'] != null)
                          Positioned(
                            left: 140,
                            top: 70,
                            child: _PreviewFace(
                              key: const Key('preview-top'),
                              label: 'top',
                              width: _scene.prismDimensions.width / 2,
                              height: _scene.prismDimensions.depth / 2,
                              color: const Color(0xFFF2CF77),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SingleChildScrollView(
                      child: SelectableText(
                        serializePrismScene(_scene),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewFace extends StatelessWidget {
  final String label;
  final double width;
  final double height;
  final Color color;

  const _PreviewFace({
    super.key,
    required this.label,
    required this.width,
    required this.height,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.brown, width: 2),
      ),
      child: SizedBox(
        width: width,
        height: height,
        child: Center(child: Text(label)),
      ),
    );
  }
}
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "2. Green: Build The Prism Scene Editor Page"
```

### 3. Red: Add The Integration Test

Create the integration test file:

```bash
mkdir -p workspace/integration_test
touch workspace/integration_test/app_test.dart
just format
git add --all
git commit --message 'touch workspace/integration_test/app_test.dart'
```

Put this exact content in `workspace/integration_test/app_test.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:prism_scene_editor/adapter/prism_scene_editor_page.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('renders the prism scene editor title', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: PrismSceneEditorPage()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Prism Scene Editor'), findsOneWidget);
  });
}
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "3. Red: Add The Integration Test"
```

### 4. Green: Wire The Real Application

Replace `workspace/lib/main.dart` with:

```dart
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
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "4. Green: Wire The Real Application"
```
