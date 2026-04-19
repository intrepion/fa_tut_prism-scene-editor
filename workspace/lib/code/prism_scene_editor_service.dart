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
