import 'package:material_ui/material_ui.dart';

import '../Utils/Parameter.dart';

// TODO(Tâm): Thay mô phỏng này bằng models/StudentModel.dart khi có model chung.
class StudentModel {
  final String name, dateOfBirth, studentId, course;
  final String? className;
  final num? score;
  final int photo;
  const StudentModel({
    required this.name,
    required this.dateOfBirth,
    required this.studentId,
    required this.course,
    required this.photo,
    this.className,
    this.score,
  });

  // Cùng chỉ số cho chân dung và QR cắt từ một thẻ gốc.
  String get image => 'assets/images/originals/student$photo.png';
  String get qrImage => 'assets/images/originals/qr$photo.png';
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const studentList = [
    StudentModel(
      name: 'Lê Minh Thiên',
      dateOfBirth: '14/02/2005',
      studentId: '2380602095',
      course: '2023 - 2027',
      photo: 1,
    ),
    StudentModel(
      name: 'Trịnh Minh Thiện',
      dateOfBirth: '06/12/2005',
      studentId: '2380602116',
      course: '2023 - 2027',
      photo: 2,
    ),
    StudentModel(
      name: 'Phan Thành Tâm',
      dateOfBirth: '11/02/2005',
      studentId: '2380601988',
      course: '2023 - 2027',
      photo: 3,
    ),
    StudentModel(
      name: 'Mai Quốc Việt',
      dateOfBirth: '18/09/2005',
      studentId: '2380614291',
      course: '2023 - 2027',
      photo: 4,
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
    // Khung trong ảnh đề rộng 405, cách hai mép màn hình 3 dp.
    final scale = ((Parameter.width - 6) / 405).clamp(0.65, 1.0);
    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
            child: Container(
              width: 405 * scale,
              padding: EdgeInsets.symmetric(
                horizontal: 6 * scale,
                vertical: 27 * scale,
              ),
              decoration: BoxDecoration(border: Border.all(width: 1.4)),
              child: Column(
                children: [
                  for (int i = 0; i < studentList.length; i++)
                    Padding(
                      padding: EdgeInsets.only(
                        top: i == 0 ? 0 : 28 * scale,
                        left: i == 0 ? 7 * scale : 0,
                        right: i == 0 ? 7 * scale : 0,
                      ),
                      child: Semantics(
                        button: true,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => itemClick(context, i),
                          child: StudentItemComponent(
                            student: studentList[i],
                            scale: scale,
                            first: i == 0,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// TODO(Thiện): Thay bản mô phỏng bằng Components/StudentItemComponent.dart.
class StudentItemComponent extends StatelessWidget {
  final StudentModel student;
  final double scale;
  final bool first;
  const StudentItemComponent({
    super.key,
    required this.student,
    required this.scale,
    required this.first,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (first ? 13 : 20) * scale,
        vertical: (first ? 6 : 13) * scale,
      ),
      decoration: BoxDecoration(
        border: Border.all(width: 1.4),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            width: 101 * scale,
            height: 87 * scale,
            decoration: BoxDecoration(
              border: Border.all(width: 1.4),
              borderRadius: BorderRadius.circular(13),
              image: DecorationImage(
                image: AssetImage(student.image),
                alignment: const Alignment(0, -0.82),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 16 * scale),
          Expanded(
            child: DefaultTextStyle(
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'Roboto',
                fontSize: (18 * scale).clamp(14.0, 18.0),
                height: 1.17,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Họ tên: ${student.name}'),
                  Text('Lớp: ${student.className ?? "Chưa có dữ liệu"}'),
                  Text('Điểm: ${student.score ?? "Chưa có dữ liệu"}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
