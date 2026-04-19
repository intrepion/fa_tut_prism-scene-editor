# Code

### 1. Red: Build The Default Prism Scene

Create the first code test file:

```bash
mkdir -p workspace/test/code
touch workspace/test/code/prism_scene_editor_service_test.dart
just format
git add --all
git commit --message 'touch workspace/test/code/prism_scene_editor_service_test.dart'
```

Put this exact content in `workspace/test/code/prism_scene_editor_service_test.dart`:

```dart
import 'package:prism_scene_editor/code/prism_scene_editor_service.dart';
import 'package:test/test.dart';

void main() {
  test('buildDefaultPrismScene returns the canonical image dimensions and camera', () {
    final scene = buildDefaultPrismScene();

    expect(scene.imageId, 'cereal-box-sheet');
    expect(scene.prismDimensions.width, 240);
    expect(scene.prismDimensions.height, 360);
    expect(scene.prismDimensions.depth, 90);
    expect(scene.camera.yawDegrees, 35);
    expect(scene.camera.pitchDegrees, -20);
    expect(scene.camera.zoom, 1.0);
  });
}
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "1. Red: Build The Default Prism Scene"
```

### 2. Green: Build The Default Prism Scene

Create the first production file:

```bash
mkdir -p workspace/lib/code
touch workspace/lib/code/prism_scene_editor_service.dart
just format
git add --all
git commit --message 'touch workspace/lib/code/prism_scene_editor_service.dart'
```

Put this exact content in `workspace/lib/code/prism_scene_editor_service.dart`:

```dart
import 'dart:convert';

import '../contracts/prism_camera.dart';
import '../contracts/prism_dimensions.dart';
import '../contracts/prism_scene.dart';

PrismScene buildDefaultPrismScene() {
  return const PrismScene(
    imageId: 'cereal-box-sheet',
    faceSelectionMap: {
      'front': 'front',
      'back': null,
      'left': null,
      'right': 'right',
      'top': 'top',
      'bottom': null,
    },
    prismDimensions: PrismDimensions(
      width: 240,
      height: 360,
      depth: 90,
    ),
    camera: PrismCamera(
      yawDegrees: 35,
      pitchDegrees: -20,
      zoom: 1.0,
    ),
  );
}

PrismScene updatePrismSceneDimensions(
  PrismScene scene, {
  required int width,
  required int height,
  required int depth,
}) {
  throw UnimplementedError();
}

PrismScene updatePrismSceneCamera(
  PrismScene scene, {
  required double yawDegrees,
  required double pitchDegrees,
  required double zoom,
}) {
  throw UnimplementedError();
}

String serializePrismScene(PrismScene scene) {
  throw UnimplementedError();
}
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "2. Green: Build The Default Prism Scene"
```

### 3. Red: Update Dimensions And Camera

Replace `workspace/test/code/prism_scene_editor_service_test.dart` with:

```dart
import 'package:prism_scene_editor/code/prism_scene_editor_service.dart';
import 'package:test/test.dart';

void main() {
  test('buildDefaultPrismScene returns the canonical image dimensions and camera', () {
    final scene = buildDefaultPrismScene();

    expect(scene.imageId, 'cereal-box-sheet');
    expect(scene.prismDimensions.width, 240);
    expect(scene.prismDimensions.height, 360);
    expect(scene.prismDimensions.depth, 90);
    expect(scene.camera.yawDegrees, 35);
    expect(scene.camera.pitchDegrees, -20);
    expect(scene.camera.zoom, 1.0);
  });

  test('updatePrismSceneDimensions changes only the dimension fields', () {
    final scene = buildDefaultPrismScene();
    final updated = updatePrismSceneDimensions(
      scene,
      width: 300,
      height: 420,
      depth: 120,
    );

    expect(updated.imageId, 'cereal-box-sheet');
    expect(updated.prismDimensions.width, 300);
    expect(updated.prismDimensions.height, 420);
    expect(updated.prismDimensions.depth, 120);
    expect(updated.camera.yawDegrees, 35);
    expect(updated.camera.pitchDegrees, -20);
    expect(updated.camera.zoom, 1.0);
  });

  test('updatePrismSceneCamera clamps zoom and preserves yaw and pitch', () {
    final scene = buildDefaultPrismScene();
    final updated = updatePrismSceneCamera(
      scene,
      yawDegrees: 40,
      pitchDegrees: -10,
      zoom: 4.0,
    );

    expect(updated.prismDimensions.width, 240);
    expect(updated.camera.yawDegrees, 40);
    expect(updated.camera.pitchDegrees, -10);
    expect(updated.camera.zoom, 2.0);
  });
}
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "3. Red: Update Dimensions And Camera"
```

### 4. Green: Update Dimensions And Camera

Replace `workspace/lib/code/prism_scene_editor_service.dart` with:

```dart
import 'dart:convert';

import '../contracts/prism_camera.dart';
import '../contracts/prism_dimensions.dart';
import '../contracts/prism_scene.dart';

PrismScene buildDefaultPrismScene() {
  return const PrismScene(
    imageId: 'cereal-box-sheet',
    faceSelectionMap: {
      'front': 'front',
      'back': null,
      'left': null,
      'right': 'right',
      'top': 'top',
      'bottom': null,
    },
    prismDimensions: PrismDimensions(
      width: 240,
      height: 360,
      depth: 90,
    ),
    camera: PrismCamera(
      yawDegrees: 35,
      pitchDegrees: -20,
      zoom: 1.0,
    ),
  );
}

double _clampZoom(double zoom) {
  if (zoom < 0.5) {
    return 0.5;
  }
  if (zoom > 2.0) {
    return 2.0;
  }
  return zoom;
}

PrismScene updatePrismSceneDimensions(
  PrismScene scene, {
  required int width,
  required int height,
  required int depth,
}) {
  return PrismScene(
    imageId: scene.imageId,
    faceSelectionMap: Map<String, String?>.from(scene.faceSelectionMap),
    prismDimensions: PrismDimensions(
      width: width,
      height: height,
      depth: depth,
    ),
    camera: scene.camera,
  );
}

PrismScene updatePrismSceneCamera(
  PrismScene scene, {
  required double yawDegrees,
  required double pitchDegrees,
  required double zoom,
}) {
  return PrismScene(
    imageId: scene.imageId,
    faceSelectionMap: Map<String, String?>.from(scene.faceSelectionMap),
    prismDimensions: scene.prismDimensions,
    camera: PrismCamera(
      yawDegrees: yawDegrees,
      pitchDegrees: pitchDegrees,
      zoom: _clampZoom(zoom),
    ),
  );
}

String serializePrismScene(PrismScene scene) {
  throw UnimplementedError();
}
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "4. Green: Update Dimensions And Camera"
```

### 5. Red: Serialize The Scene Deterministically

Replace `workspace/test/code/prism_scene_editor_service_test.dart` with:

```dart
import 'package:prism_scene_editor/code/prism_scene_editor_service.dart';
import 'package:test/test.dart';

void main() {
  test('buildDefaultPrismScene returns the canonical image dimensions and camera', () {
    final scene = buildDefaultPrismScene();

    expect(scene.imageId, 'cereal-box-sheet');
    expect(scene.prismDimensions.width, 240);
    expect(scene.prismDimensions.height, 360);
    expect(scene.prismDimensions.depth, 90);
    expect(scene.camera.yawDegrees, 35);
    expect(scene.camera.pitchDegrees, -20);
    expect(scene.camera.zoom, 1.0);
  });

  test('updatePrismSceneDimensions changes only the dimension fields', () {
    final scene = buildDefaultPrismScene();
    final updated = updatePrismSceneDimensions(
      scene,
      width: 300,
      height: 420,
      depth: 120,
    );

    expect(updated.imageId, 'cereal-box-sheet');
    expect(updated.prismDimensions.width, 300);
    expect(updated.prismDimensions.height, 420);
    expect(updated.prismDimensions.depth, 120);
    expect(updated.camera.yawDegrees, 35);
    expect(updated.camera.pitchDegrees, -20);
    expect(updated.camera.zoom, 1.0);
  });

  test('updatePrismSceneCamera clamps zoom and preserves yaw and pitch', () {
    final scene = buildDefaultPrismScene();
    final updated = updatePrismSceneCamera(
      scene,
      yawDegrees: 40,
      pitchDegrees: -10,
      zoom: 4.0,
    );

    expect(updated.prismDimensions.width, 240);
    expect(updated.camera.yawDegrees, 40);
    expect(updated.camera.pitchDegrees, -10);
    expect(updated.camera.zoom, 2.0);
  });

  test('serializePrismScene preserves the exact scene data in deterministic JSON', () {
    final scene = buildDefaultPrismScene();

    expect(
      serializePrismScene(scene),
      '{"image_id":"cereal-box-sheet","face_selection_map":{"front":"front","back":null,"left":null,"right":"right","top":"top","bottom":null},"prism_dimensions":{"width":240,"height":360,"depth":90},"camera":{"yaw_degrees":35.0,"pitch_degrees":-20.0,"zoom":1.0}}',
    );
  });
}
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "5. Red: Serialize The Scene Deterministically"
```

### 6. Green: Serialize The Scene Deterministically

Replace `workspace/lib/code/prism_scene_editor_service.dart` with:

```dart
import 'dart:convert';

import '../contracts/prism_camera.dart';
import '../contracts/prism_dimensions.dart';
import '../contracts/prism_scene.dart';

PrismScene buildDefaultPrismScene() {
  return const PrismScene(
    imageId: 'cereal-box-sheet',
    faceSelectionMap: {
      'front': 'front',
      'back': null,
      'left': null,
      'right': 'right',
      'top': 'top',
      'bottom': null,
    },
    prismDimensions: PrismDimensions(
      width: 240,
      height: 360,
      depth: 90,
    ),
    camera: PrismCamera(
      yawDegrees: 35,
      pitchDegrees: -20,
      zoom: 1.0,
    ),
  );
}

double _clampZoom(double zoom) {
  if (zoom < 0.5) {
    return 0.5;
  }
  if (zoom > 2.0) {
    return 2.0;
  }
  return zoom;
}

PrismScene updatePrismSceneDimensions(
  PrismScene scene, {
  required int width,
  required int height,
  required int depth,
}) {
  return PrismScene(
    imageId: scene.imageId,
    faceSelectionMap: Map<String, String?>.from(scene.faceSelectionMap),
    prismDimensions: PrismDimensions(
      width: width,
      height: height,
      depth: depth,
    ),
    camera: scene.camera,
  );
}

PrismScene updatePrismSceneCamera(
  PrismScene scene, {
  required double yawDegrees,
  required double pitchDegrees,
  required double zoom,
}) {
  return PrismScene(
    imageId: scene.imageId,
    faceSelectionMap: Map<String, String?>.from(scene.faceSelectionMap),
    prismDimensions: scene.prismDimensions,
    camera: PrismCamera(
      yawDegrees: yawDegrees,
      pitchDegrees: pitchDegrees,
      zoom: _clampZoom(zoom),
    ),
  );
}

String serializePrismScene(PrismScene scene) {
  return jsonEncode({
    'image_id': scene.imageId,
    'face_selection_map': {
      'front': scene.faceSelectionMap['front'],
      'back': scene.faceSelectionMap['back'],
      'left': scene.faceSelectionMap['left'],
      'right': scene.faceSelectionMap['right'],
      'top': scene.faceSelectionMap['top'],
      'bottom': scene.faceSelectionMap['bottom'],
    },
    'prism_dimensions': {
      'width': scene.prismDimensions.width,
      'height': scene.prismDimensions.height,
      'depth': scene.prismDimensions.depth,
    },
    'camera': {
      'yaw_degrees': scene.camera.yawDegrees,
      'pitch_degrees': scene.camera.pitchDegrees,
      'zoom': scene.camera.zoom,
    },
  });
}
```

Run:

```bash
just format
just check-all
git add --all
git commit --message "6. Green: Serialize The Scene Deterministically"
```
