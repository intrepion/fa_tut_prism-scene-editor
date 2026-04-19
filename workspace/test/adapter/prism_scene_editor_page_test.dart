import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_scene_editor/adapter/prism_scene_editor_page.dart';

void main() {
  testWidgets('edits the live scene and keeps the preview in sync', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: PrismSceneEditorPage()));
    await tester.pumpAndSettle();

    expect(
      find.text('cereal-box-sheet / 240 x 360 x 90 / 35 / -20 / 1.0'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('preview-front')), findsOneWidget);

    await tester.enterText(find.byKey(const Key('width-input')), '300');
    await tester.pump();

    expect(find.textContaining('"width":300'), findsOneWidget);

    await tester.tap(find.byKey(const Key('zoom-in')));
    await tester.pumpAndSettle();

    expect(
      find.text('cereal-box-sheet / 300 x 360 x 90 / 35 / -20 / 1.2'),
      findsOneWidget,
    );
  });
}
