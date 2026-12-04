import 'dart:typed_data';

import 'package:dragon_cupertino_design/dragon_cupertino_design.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/pump_dragon.dart';

class _BrokenImage extends ImageProvider<_BrokenImage> {
  @override
  Future<_BrokenImage> obtainKey(ImageConfiguration configuration) =>
      Future.value(this);

  @override
  ImageStreamCompleter loadImage(
    _BrokenImage key,
    ImageDecoderCallback decode,
  ) => OneFrameImageStreamCompleter(Future<ImageInfo>.error('broken'));
}

void main() {
  group('DragonAvatar', () {
    testWidgets('shows up to two uppercase initials', (tester) async {
      await pumpDragon(
        tester,
        const DragonAvatar(initials: 'nguyen van a', size: 56),
      );
      expect(find.text('NG'), findsOneWidget);
      expect(tester.getSize(find.byType(DragonAvatar)), const Size(56, 56));
    });

    testWidgets('falls back to icon without image or initials', (tester) async {
      await pumpDragon(tester, const DragonAvatar(semanticLabel: 'Ảnh'));
      expect(find.byIcon(CupertinoIcons.person_fill), findsOneWidget);
      expect(find.bySemanticsLabel('Ảnh'), findsOneWidget);
    });

    testWidgets('falls back when the image fails to load', (tester) async {
      await pumpDragon(
        tester,
        DragonAvatar(image: _BrokenImage(), initials: 'ab'),
      );
      await tester.pump();
      expect(find.text('AB'), findsOneWidget);
    });

    testWidgets('initials ignore large system text', (tester) async {
      await pumpDragon(
        tester,
        const DragonAvatar(initials: 'ab'),
        textScale: 3,
      );
      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byType(DragonAvatar)), const Size(40, 40));
    });

    testWidgets('accepts a memory image', (tester) async {
      final transparentPixel = Uint8List.fromList(const [
        0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, //
        0x0D, 0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00,
        0x00, 0x01, 0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89,
        0x00, 0x00, 0x00, 0x0D, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63,
        0x00, 0x01, 0x00, 0x00, 0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4,
        0x00, 0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60,
        0x82,
      ]);
      await pumpDragon(
        tester,
        DragonAvatar(image: MemoryImage(transparentPixel)),
      );
      expect(find.byType(Image), findsOneWidget);
    });
  });

  group('DragonRefreshableList', () {
    testWidgets('renders items with separators', (tester) async {
      await tester.pumpWidget(
        CupertinoApp(
          home: DragonRefreshableList(
            itemCount: 3,
            itemBuilder: (_, i) => Text('Item $i'),
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            onRefresh: () async {},
          ),
        ),
      );
      expect(find.text('Item 0'), findsOneWidget);
      expect(find.text('Item 2'), findsOneWidget);
    });

    testWidgets('pull down calls onRefresh', (tester) async {
      var refreshes = 0;
      await tester.pumpWidget(
        CupertinoApp(
          home: DragonRefreshableList(
            itemCount: 2,
            itemBuilder: (_, i) => SizedBox(height: 60, child: Text('Item $i')),
            onRefresh: () async => refreshes++,
          ),
        ),
      );
      await tester.fling(find.text('Item 0'), const Offset(0, 300), 1000);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      expect(refreshes, 1);
    });
  });
}
