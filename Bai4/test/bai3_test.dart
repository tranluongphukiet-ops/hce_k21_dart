import 'package:bai3/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('todo app shows remaining tasks and list items', (tester) async {
    await tester.pumpWidget(const TodoApp());

    expect(find.text('Quản lý việc cần làm'), findsOneWidget);
    expect(find.text('Còn lại: 2 việc'), findsOneWidget);
    expect(find.text('Học Flutter'), findsOneWidget);
    expect(find.text('Viết báo cáo'), findsOneWidget);
    expect(find.text('Nộp bài'), findsOneWidget);
  });
}
