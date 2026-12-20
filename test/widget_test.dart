// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pocket_status_1/main.dart';
import 'package:pocket_status_1/widgets/template_cards.dart';

void main() {
  testWidgets('Dashboard menampilkan judul Pocket Status',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PocketStatusApp());
    await tester.pump();

    expect(find.text('Pocket Status'), findsOneWidget);
    expect(find.text('Perangkat Terhubung'), findsOneWidget);
  });

  testWidgets('TemplateCardWrapper menampilkan gambar dari aset',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TemplateCardWrapper(
            title: 'Waktu',
            subtitle: 'Jam dan tanggal',
            displayWidget: const SizedBox.shrink(),
            imageAsset: 'assets/waktu.jpg',
          ),
        ),
      ),
    );

    final provider = tester.widget<Image>(find.byType(Image)).image;
    expect(provider, isA<AssetImage>());
    expect((provider as AssetImage).assetName, 'assets/waktu.jpg');
  });
}
