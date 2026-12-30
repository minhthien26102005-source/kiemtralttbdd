import 'package:material_ui/material_ui.dart';

import '../Utils/Parameter.dart';
import '../models/StudentModel.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const List<StudentModel> studentList = [
    StudentModel(
      name: 'Lê Minh Thiên',
      birthday: '14/02/2005',
      studentId: '2380602095',
      course: '2023 - 2027',
      id: 1,
      className: '23DTHB3',
      score: 10.0,
      image: 'assets/images/originals/student1.png',
    ),
    StudentModel(
      name: 'Trịnh Minh Thiện',
      birthday: '06/12/2005',
      studentId: '2380602116',
      course: '2023 - 2027',
      id: 2,
      className: '23DTHB3',
      score: 10.0,
      image: 'assets/images/originals/student2.png',
    ),
    StudentModel(
      name: 'Phan Thành Tâm',
      birthday: '11/02/2005',
      studentId: '2380601988',
      course: '2023 - 2027',
      id: 3,
      className: '23DTHB3',
      score: 10.0,
      image: 'assets/images/originals/student3.png',
    ),
    StudentModel(
      name: 'Mai Quốc Việt',
      birthday: '18/09/2005',
      studentId: '2380614291',
      course: '2023 - 2027',
      id: 4,
      className: '23DTHB3',
      score: 10.0,
      image: 'assets/images/originals/student4.png',
    ),
  ];

  void itemClick(BuildContext context, int index) {
    Navigator.pushNamed(
      context,
      '/StudentDetail',
      arguments: studentList[index],
    );
  }

  @override
  Widget build(BuildContext context) {
    Parameter.update(context);
    double maxWidth = Parameter.heigh.clamp(405.0, 600.0);
    double width = (Parameter.width - 6).clamp(0.0, maxWidth);
    double scale = (width / 405).clamp(0.5, 1.0);
    Widget list = Container(
      width: width,
      padding: EdgeInsets.symmetric(
        horizontal: 6 * scale,
        vertical: 27 * scale,
      ),
      decoration: BoxDecoration(border: Border.all(width: 1.4)),
      child: Column(
        children: [
          for (int i = 0; i < studentList.length; i++)
            Padding(
              padding: i == 0
                  ? EdgeInsets.symmetric(horizontal: 7 * scale)
                  : EdgeInsets.only(top: 28 * scale),
              child: StudentItemComponent(
                student: studentList[i],
                scale: scale,
                first: i == 0,
                onTap: () => itemClick(context, i),
              ),
            ),
        ],
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
            child: list,
          ),
        ),
      ),
    );
  }
}

// TODO(Thiện): Thay bằng Components/StudentItemComponent.dart khi có bản chính thức.
class StudentItemComponent extends StatelessWidget {
  final StudentModel student;
  final double scale;
  final bool first;
  final VoidCallback onTap;

  const StudentItemComponent({
    super.key,
    required this.student,
    required this.scale,
    required this.first,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    double score = student.score;
    String points = score % 1 == 0
        ? score.toStringAsFixed(0)
        : score.toString();
    TextStyle style = TextStyle(
      color: Colors.black,
      fontSize: (18 * scale).clamp(14.0, 18.0),
      height: 1.17,
    );
    Border border = Border.all(width: 1.4);
    Widget portrait = Container(
      width: 101 * scale,
      height: 87 * scale,
      decoration: BoxDecoration(
        border: border,
        borderRadius: BorderRadius.circular(13),
        image: DecorationImage(
          image: AssetImage(student.image),
          alignment: const Alignment(0, -0.82),
          fit: BoxFit.cover,
        ),
      ),
    );
    Widget info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Họ tên: ${student.name}', style: style),
        Text('Lớp: ${student.className}', style: style),
        Text('Điểm: $points', style: style),
      ],
    );
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: (first ? 13 : 20) * scale,
            vertical: (first ? 6 : 13) * scale,
          ),
          decoration: BoxDecoration(
            border: border,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              portrait,
              SizedBox(width: 16 * scale),
              Expanded(child: info),
            ],
          ),
        ),
      ),
    );
  }
}
