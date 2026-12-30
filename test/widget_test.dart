import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:student_card_app/main.dart';
import 'package:student_card_app/views/HomeView.dart';

void main() {
  for (final size in [
    const Size(393, 852),
    const Size(320, 568),
    const Size(852, 393),
  ]) {
    testWidgets('Open all four cards and return at $size', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();
      expect(find.byType(StudentItemComponent), findsNWidgets(4));
      for (final student in HomeView.studentList) {
        expect(find.text('Họ tên: ${student.name}'), findsOneWidget);
        expect(find.text('Lớp: ${student.className}'), findsOneWidget);
        expect(find.text('Điểm: ${student.score}'), findsOneWidget);
        final photo = find.byWidgetPredicate((widget) {
          if (widget is! Container) return false;
          final decoration = widget.decoration;
          return decoration is BoxDecoration &&
              decoration.image?.image == AssetImage(student.image);
        });
        await tester.ensureVisible(photo);
        await tester.pumpAndSettle();
        await tester.tap(photo);
        await tester.pumpAndSettle();
        expect(find.text('THẺ SINH VIÊN'), findsOneWidget);
        for (final value in [
          student.name.toUpperCase(),
          student.dateOfBirth,
          student.studentId,
          student.course,
        ]) {
          expect(find.text(value), findsOneWidget);
        }
        expect(find.image(AssetImage(student.image)), findsOneWidget);
        expect(find.image(AssetImage(student.qrImage)), findsOneWidget);
        expect(
          find.image(const AssetImage('assets/images/demo/logo.png')),
          findsOneWidget,
        );
        expect(
          tester.getRect(find.text(student.dateOfBirth)).right,
          lessThan(
            tester.getRect(find.image(AssetImage(student.qrImage))).left,
          ),
        );
        expect(tester.takeException(), isNull);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(HomeView), findsOneWidget);
      }
    });
  }
  testWidgets('Reject missing student data', (tester) async {
    await tester.pumpWidget(const MyApp());
    Navigator.of(tester.element(find.byType(HomeView)))
        .pushNamed('/StudentDetail');
    await tester.pumpAndSettle();
    expect(find.text('Không có dữ liệu sinh viên.'), findsOneWidget);
  });
}
