import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldnote/features/focus/presentation/widgets/focus_timer_widget.dart';
import 'package:fieldnote/features/focus/presentation/providers/focus_providers.dart';

void main() {
  testWidgets('Focus timer displays initial state', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: FocusTimerWidget(),
          ),
        ),
      ),
    );

    // Should show initial time
    expect(find.text('25:00'), findsOneWidget);
    
    // Should show start button
    expect(find.text('開始'), findsOneWidget);
    
    // Should show ready state
    expect(find.text('準備完了'), findsOneWidget);
  });

  testWidgets('Focus timer starts countdown', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: FocusTimerWidget(),
          ),
        ),
      ),
    );

    // Tap start button
    await tester.tap(find.text('開始'));
    await tester.pump();

    // Should show pause button
    expect(find.text('一時停止'), findsOneWidget);
    
    // Should show running state
    expect(find.text('集中中...'), findsOneWidget);
  });

  testWidgets('Focus timer can be paused and resumed', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: FocusTimerWidget(),
          ),
        ),
      ),
    );

    // Start timer
    await tester.tap(find.text('開始'));
    await tester.pump();

    // Pause timer
    await tester.tap(find.text('一時停止'));
    await tester.pump();

    // Should show resume button
    expect(find.text('再開'), findsOneWidget);
    
    // Should show paused state
    expect(find.text('一時停止'), findsOneWidget);

    // Resume timer
    await tester.tap(find.text('再開'));
    await tester.pump();

    // Should be running again
    expect(find.text('集中中...'), findsOneWidget);
  });

  testWidgets('Focus timer can be stopped', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: FocusTimerWidget(),
          ),
        ),
      ),
    );

    // Start timer
    await tester.tap(find.text('開始'));
    await tester.pump();

    // Stop timer
    await tester.tap(find.text('停止'));
    await tester.pump();

    // Should reset to initial state
    expect(find.text('25:00'), findsOneWidget);
    expect(find.text('開始'), findsOneWidget);
    expect(find.text('準備完了'), findsOneWidget);
  });
}
