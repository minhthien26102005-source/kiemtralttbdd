import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:student_card_app/main.dart';
import 'package:student_card_app/views/HomeView.dart';

void main() {
  test('Each portrait and QR come from the same original card', () {
    expect(HomeView.studentList.map((s) => s.studentId).toSet(), hasLength(4));
    for (var i = 0; i < 4; i++) {
      final student = HomeView.studentList[i];
      expect(student.studentId, matches(RegExp(r'^\d{10}$')));
      expect(student.course, '2023 - 2027');
      expect(student.className, isNull);
      expect(student.score, isNull);
      expect(student.image, 'assets/images/originals/student${i + 1}.png');
      expect(student.qrImage, 'assets/images/originals/qr${i + 1}.png');
    }
  });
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
        final photo = find.byWidgetPredicate((widget) {
          if (widget is! Container) return false;
          final decoration = widget.decoration;
          return decoration is BoxDecoration &&
              decoration.image?.image == AssetImage(student.image);
        });
        final item = find.ancestor(
          of: photo,
          matching: find.byType(StudentItemComponent),
        );
        Finder line(String text) =>
            find.descendant(of: item, matching: find.text(text));
        final name = line('Họ tên: ${student.name}');
        final className = line('Lớp: Chưa có dữ liệu');
        final score = line('Điểm: Chưa có dữ liệu');
        expect(name, findsOneWidget);
        expect(className, findsOneWidget);
        expect(score, findsOneWidget);
        await tester.ensureVisible(item);
        await tester.pumpAndSettle();
        final rect = tester.getRect(item);
        final scale = ((size.width - 6) / 405).clamp(0.65, 1.0);
        final portrait = tester.getRect(photo);
        expect(portrait.width, closeTo(101 * scale, 0.1));
        expect(portrait.height, closeTo(87 * scale, 0.1));
        final first = student == HomeView.studentList.first;
        expect(rect.width, closeTo((first ? 376 : 390) * scale, 1));
        expect(rect.height, greaterThanOrEqualTo((first ? 101 : 115) * scale));
        expect(rect.contains(portrait.center), isTrue);
        for (final target in [
          tester.getCenter(photo),
          tester.getCenter(name),
          tester.getCenter(className),
          tester.getCenter(score),
          rect.centerRight - const Offset(5, 0),
        ]) {
          await tester.tapAt(target);
          await tester.pumpAndSettle();
          expect(find.text('THẺ SINH VIÊN'), findsOneWidget);
          final context = tester.element(find.text('THẺ SINH VIÊN'));
          expect(ModalRoute.of(context)?.settings.arguments, same(student));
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
            find.image(const AssetImage('assets/images/originals/logo.png')),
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
      }
    });
  }
  testWidgets('The gap between students does not open a card', (tester) async {
    await tester.pumpWidget(const MyApp());
    final first = tester.getRect(find.byType(StudentItemComponent).first);
    await tester.tapAt(first.bottomCenter + const Offset(0, 5));
    await tester.pumpAndSettle();
    expect(find.byType(HomeView), findsOneWidget);
  });
  testWidgets('Reject missing student data', (tester) async {
    await tester.pumpWidget(const MyApp());
    Navigator.of(tester.element(find.byType(HomeView)))
        .pushNamed('/StudentDetail');
    await tester.pumpAndSettle();
    expect(find.text('Không có dữ liệu sinh viên.'), findsOneWidget);
  });
}
