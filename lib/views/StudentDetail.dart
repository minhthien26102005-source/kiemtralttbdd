import 'package:material_ui/material_ui.dart';

import '../models/StudentModel.dart';

class StudentDetail extends StatelessWidget {
  const StudentDetail({super.key});

  static const blue = Color(0xff216b85);
  static const red = Color(0xffb52232);

  @override
  Widget build(BuildContext context) {
    Object? student = ModalRoute.of(context)?.settings.arguments;
    if (student is! StudentModel) {
      return const Scaffold(
        body: Center(child: Text('Không có dữ liệu sinh viên.')),
      );
    }
    double inset = MediaQuery.sizeOf(context).shortestSide < 360 ? 10 : 16;
    return Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.all(inset),
        child: Center(
          child: AspectRatio(
            aspectRatio: 1.68,
            child: LayoutBuilder(
              builder: (context, bounds) => card(student, bounds.maxWidth),
            ),
          ),
        ),
      ),
    );
  }

  Widget card(StudentModel student, double width) {
    Widget body = Row(
      children: [
        SizedBox(width: width * .026),
        Image(
          image: AssetImage(student.image),
          width: width * .243,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
        SizedBox(width: width * .017),
        Expanded(child: details(student, width)),
        SizedBox(width: width * .07),
      ],
    );
    Widget stripe = Row(
      children: [
        Expanded(flex: 64, child: Container(color: blue)),
        const SizedBox(width: 2),
        Expanded(flex: 36, child: Container(color: red)),
      ],
    );
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xffeee7d7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          const Spacer(flex: 5),
          Expanded(flex: 24, child: header(width)),
          const Spacer(flex: 8),
          Expanded(flex: 53, child: body),
          const Spacer(flex: 5),
          Expanded(flex: 5, child: stripe),
        ],
      ),
    );
  }

  Widget header(double width) {
    const title = TextStyle(
      color: blue,
      fontSize: 54,
      fontWeight: FontWeight.bold,
      letterSpacing: 2,
      height: 1,
    );
    const subtitle = TextStyle(color: red, height: 1);
    Widget school = Column(
      children: [
        const Expanded(
          flex: 3,
          child: FittedBox(child: Text('HUTECH', style: title)),
        ),
        Container(height: 1, color: blue),
        const Expanded(
          child: FittedBox(
            child: Text('Đại học Công nghệ Tp.HCM', style: subtitle),
          ),
        ),
      ],
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image(
          image: const AssetImage('assets/images/originals/logo.png'),
          width: width * .124,
        ),
        SizedBox(width: width * .019),
        SizedBox(width: width * .457, child: school),
      ],
    );
  }

  Widget details(StudentModel student, double width) {
    TextStyle title = TextStyle(
      color: blue,
      fontWeight: FontWeight.bold,
      fontSize: width * .043,
    );
    TextStyle text = TextStyle(
      color: Colors.black,
      fontFamily: 'Roboto',
      fontSize: width * .037,
      height: 1.15,
    );
    Widget info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: field('Ngày sinh', student.birthday)),
        Expanded(child: field('MSSV', student.studentId)),
        Expanded(child: field('Khóa', student.course)),
      ],
    );
    Widget bottom = Row(
      children: [
        Expanded(child: info),
        SizedBox(width: width * .02),
        Image(
          image: AssetImage('assets/images/originals/qr${student.id}.png'),
          width: width * .176,
        ),
        SizedBox(width: width * .03),
      ],
    );
    return DefaultTextStyle(
      style: text,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 28,
            child: Align(
              alignment: Alignment.topCenter,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text('THẺ SINH VIÊN', style: title),
              ),
            ),
          ),
          Expanded(
            flex: 20,
            child: field('Họ tên', student.name.toUpperCase(), bold: true),
          ),
          Expanded(flex: 52, child: bottom),
        ],
      ),
    );
  }

  Widget field(String label, String value, {bool bold = false}) {
    const strong = TextStyle(fontWeight: FontWeight.bold);
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.topLeft,
      child: Row(
        children: [
          Text('$label: ', style: strong),
          Text(value, style: bold ? strong : null),
        ],
      ),
    );
  }
}
