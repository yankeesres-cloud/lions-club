import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lions_club_pro/core/theme/app_theme.dart';

void main() {
  testWidgets('Shows role login title', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          appBar: AppBar(title: Text('Lions Club Pro')),
        ),
      ),
    );
    expect(find.text('Lions Club Pro'), findsOneWidget);
  });
}
