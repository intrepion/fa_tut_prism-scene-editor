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

  test(
    'serializePrismScene preserves the exact scene data in deterministic JSON',
    () {
      final scene = buildDefaultPrismScene();

      expect(
        serializePrismScene(scene),
        '{"image_id":"cereal-box-sheet","face_selection_map":{"front":"front","back":null,"left":null,"right":"right","top":"top","bottom":null},"prism_dimensions":{"width":240,"height":360,"depth":90},"camera":{"yaw_degrees":35.0,"pitch_degrees":-20.0,"zoom":1.0}}',
      );
    },
  );
}
