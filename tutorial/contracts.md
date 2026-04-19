# Contracts

Create the shared contract files:

```bash
mkdir -p workspace/lib/contracts
touch workspace/lib/contracts/prism_dimensions.dart
just format
git add --all
git commit --message 'touch workspace/lib/contracts/prism_dimensions.dart'
touch workspace/lib/contracts/prism_camera.dart
just format
git add --all
git commit --message 'touch workspace/lib/contracts/prism_camera.dart'
touch workspace/lib/contracts/prism_scene.dart
just format
git add --all
git commit --message 'touch workspace/lib/contracts/prism_scene.dart'
```

Put this exact content in `workspace/lib/contracts/prism_dimensions.dart`:

```dart
class PrismDimensions {
  final int width;
  final int height;
  final int depth;

  const PrismDimensions({
    required this.width,
    required this.height,
    required this.depth,
  });
}
```

Put this exact content in `workspace/lib/contracts/prism_camera.dart`:

```dart
class PrismCamera {
  final double yawDegrees;
  final double pitchDegrees;
  final double zoom;

  const PrismCamera({
    required this.yawDegrees,
    required this.pitchDegrees,
    required this.zoom,
  });
}
```

Put this exact content in `workspace/lib/contracts/prism_scene.dart`:

```dart
import 'prism_camera.dart';
import 'prism_dimensions.dart';

class PrismScene {
  final String imageId;
  final Map<String, String?> faceSelectionMap;
  final PrismDimensions prismDimensions;
  final PrismCamera camera;

  const PrismScene({
    required this.imageId,
    required this.faceSelectionMap,
    required this.prismDimensions,
    required this.camera,
  });
}
```

Do not add tests here. Keep this layer limited to interfaces and small shared types.

Then run:

```bash
just format
just check-all
git add --all
git commit --message "Define prism-scene-editor Flutter contracts"
```
