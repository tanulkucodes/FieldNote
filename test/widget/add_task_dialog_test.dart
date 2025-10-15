import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fieldnote/features/tasks/presentation/widgets/add_task_dialog.dart';

void main() {
  testWidgets('Add task dialog displays form fields', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: AddTaskDialog(),
          ),
        ),
      ),
    );

    // Should show title
    expect(find.text('タスクを追加'), findsOneWidget);

    // Should show form fields
    expect(find.text('タイトル *'), findsOneWidget);
    expect(find.text('メモ'), findsOneWidget);
    expect(find.text('優先度'), findsOneWidget);
    expect(find.text('予想時間 (分)'), findsOneWidget);
    expect(find.text('タグ'), findsOneWidget);

    // Should show buttons
    expect(find.text('キャンセル'), findsOneWidget);
    expect(find.text('追加'), findsOneWidget);
  });

  testWidgets('Add task dialog validates required fields', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: AddTaskDialog(),
          ),
        ),
      ),
    );

    // Try to submit without title
    await tester.tap(find.text('追加'));
    await tester.pump();

    // Should show validation error
    expect(find.text('タイトルを入力してください'), findsOneWidget);
  });

  testWidgets('Add task dialog accepts valid input', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: AddTaskDialog(),
          ),
        ),
      ),
    );

    // Enter title
    await tester.enterText(
      find.widgetWithText(TextFormField, 'タイトル *'),
      'Test Task',
    );

    // Enter notes
    await tester.enterText(
      find.widgetWithText(TextFormField, 'メモ'),
      'Test notes',
    );

    await tester.pump();

    // Should not show validation error
    expect(find.text('タイトルを入力してください'), findsNothing);
  });

  testWidgets('Add task dialog can be cancelled', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => const AddTaskDialog(),
                  );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );

    // Open dialog
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    // Cancel dialog
    await tester.tap(find.text('キャンセル'));
    await tester.pumpAndSettle();

    // Dialog should be closed
    expect(find.text('タスクを追加'), findsNothing);
  });
}
