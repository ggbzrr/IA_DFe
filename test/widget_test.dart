// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

import 'package:nfce_app/app.dart';

void main() {
  testWidgets('NfceApp should build without errors', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: NfceApp()));
    // The app uses a router, so just confirm it renders a MaterialApp
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
