import 'package:material_ui/material_ui.dart';

import '../Utils/Parameter.dart';

// TODO(Tâm): Thay mô phỏng này bằng models/StudentModel.dart khi có model chung.
class StudentModel {
  final String name, className, dateOfBirth, studentId, course;
  final int score;
  final int photo;
  const StudentModel(
    this.name,
    this.className,
    this.score,
    this.dateOfBirth,
    this.studentId,
    this.course,
    this.photo,
  );

  String get image => 'assets/images/demo/student$photo.png';
  String get qrImage => 'assets/images/demo/qr$photo.png';
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static const studentList = [
    StudentModel(
      'Nguyễn Văn A',
      '22DTHC1',
      6,
      '01/01/2004',
      '2211060001',
      '2022 - 2026',
      1,
    ),
    StudentModel(
      'Trần Văn B',
      '22DTHC2',
      7,
      '16/03/2004',
      '2211060002',
      '2022 - 2026',
      2,
    ),
    StudentModel(
      'Lê Thị C',
      '23DTHC3',
      8,
      '20/08/2005',
      '2211060003',
      '2023 - 2027',
      3,
    ),
    StudentModel(
      'Phạm Thị D',
      '23DTHC4',
      9,
      '12/11/2005',
      '2211060004',
      '2023 - 2027',
      4,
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
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              for (int i = 0; i < studentList.length; i++)
                StudentItemComponent(
                  student: studentList[i],
                  onImageTap: () => itemClick(context, i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// TODO(Thiện): Thay bản mô phỏng bằng Components/StudentItemComponent.dart.
class StudentItemComponent extends StatelessWidget {
  final StudentModel student;
  final VoidCallback onImageTap;
  const StudentItemComponent({
    super.key,
    required this.student,
    required this.onImageTap,
  });

  @override
  Widget build(BuildContext context) {
    final photoWidth = ((Parameter.width - 32) * 0.30).clamp(48.0, 120.0);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onImageTap,
            child: Semantics(
              button: true,
              label: 'Xem thẻ ${student.name}',
              child: Container(
                width: photoWidth,
                height: photoWidth * 1.25,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage(student.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: DefaultTextStyle(
              style: const TextStyle(
                color: Colors.black,
                fontFamily: 'Roboto',
                fontSize: 14,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Họ tên: ${student.name}'),
                  const SizedBox(height: 10),
                  Text('Lớp: ${student.className}'),
                  const SizedBox(height: 10),
                  Text('Điểm: ${student.score}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
