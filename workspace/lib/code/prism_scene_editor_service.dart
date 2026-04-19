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
    prismDimensions: PrismDimensions(width: 240, height: 360, depth: 90),
    camera: PrismCamera(yawDegrees: 35, pitchDegrees: -20, zoom: 1.0),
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
