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
