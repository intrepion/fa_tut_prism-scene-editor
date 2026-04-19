import 'package:prism_scene_editor/code/prism_scene_editor_service.dart';
import 'package:test/test.dart';

void main() {
  test(
    'buildDefaultPrismScene returns the canonical image dimensions and camera',
    () {
      final scene = buildDefaultPrismScene();

      expect(scene.imageId, 'cereal-box-sheet');
      expect(scene.prismDimensions.width, 240);
      expect(scene.prismDimensions.height, 360);
      expect(scene.prismDimensions.depth, 90);
      expect(scene.camera.yawDegrees, 35);
      expect(scene.camera.pitchDegrees, -20);
      expect(scene.camera.zoom, 1.0);
    },
  );
}
