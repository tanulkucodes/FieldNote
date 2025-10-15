import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldnote/features/dashboard/presentation/dashboard_screen.dart';

void main() {
  testWidgets('Dashboard screen shows metric cards', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: DashboardScreen(),
        ),
      ),
    );

    // Verify metric cards are displayed
    expect(find.text('今日完了'), findsOneWidget);
    expect(find.text('計画済み'), findsOneWidget);
    expect(find.text('集中スコア'), findsOneWidget);
    expect(find.text('集中時間'), findsOneWidget);
  });

  testWidgets('Dashboard screen shows quick add section', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: DashboardScreen(),
        ),
      ),
    );

    // Verify quick add section
    expect(find.text('クイック追加'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('Dashboard screen shows daily insights', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: DashboardScreen(),
        ),
      ),
    );

    // Verify insights section
    expect(find.text('今日のインサイト'), findsOneWidget);
  });
}
