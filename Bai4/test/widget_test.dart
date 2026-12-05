import 'package:bai3/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('todo app smoke test', (tester) async {
    await tester.pumpWidget(const TodoApp());

    expect(find.text('Quản lý việc cần làm'), findsOneWidget);
    expect(find.text('Còn lại: 2 việc'), findsOneWidget);
    expect(find.text('Học Flutter'), findsOneWidget);
  });
}
