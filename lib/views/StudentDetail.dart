import 'package:material_ui/material_ui.dart';

import 'HomeView.dart' show StudentModel;

class StudentDetail extends StatelessWidget {
  const StudentDetail({super.key});

  static const blue = Color(0xff005596);
  static const red = Color(0xffb52232);

  Widget field(String label, String value, {bool bold = false}) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(
            value,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final student = ModalRoute.of(context)?.settings.arguments;
    if (student is! StudentModel) {
      return const Scaffold(
        body: Center(child: Text('Không có dữ liệu sinh viên.')),
      );
    }

    // Khung 420 × 250 co đồng đều cả khi xoay ngang.
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: FittedBox(
              child: Container(
                width: 420,
                height: 250,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xfff0eddf),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DefaultTextStyle(
                  style: const TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 16,
                    color: Colors.black,
                    height: 1.15,
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 12,
                        left: 74,
                        child: Row(
                          children: [
                            const Image(
                              image: AssetImage('assets/images/demo/logo.png'),
                              width: 55,
                              height: 64,
                            ),
                            const SizedBox(width: 9),
                            SizedBox(
                              width: 204,
                              child: Column(
                                children: [
                                  const FittedBox(
                                    child: Text(
                                      'HUTECH',
                                      style: TextStyle(
                                        color: blue,
                                        fontSize: 54,
                                        letterSpacing: 2,
                                        fontWeight: FontWeight.bold,
                                        height: 1,
                                      ),
                                    ),
                                  ),
                                  Container(height: 1, color: blue),
                                  const FittedBox(
                                    child: Text(
                                      'Đại học Công nghệ Tp.HCM',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: red,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 8,
                        top: 93,
                        child: Image(
                          image: AssetImage(student.image),
                          width: 105,
                          height: 136,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const Positioned(
                        left: 120,
                        right: 16,
                        top: 91,
                        child: Center(
                          child: Text(
                            'THẺ SINH VIÊN',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: blue,
                              fontSize: 21,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 122,
                        right: 12,
                        top: 129,
                        child: field(
                          'Họ tên',
                          student.name.toUpperCase(),
                          bold: true,
                        ),
                      ),
                      Positioned(
                        left: 122,
                        right: 105,
                        top: 156,
                        bottom: 23,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            field('Ngày sinh', student.dateOfBirth),
                            field('MSSV', student.studentId),
                            field('Khóa', student.course),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 27,
                        bottom: 13,
                        child: Column(
                          children: [
                            Image(
                              image: AssetImage(student.qrImage),
                              width: 74,
                              height: 74,
                              filterQuality: FilterQuality.none,
                            ),
                            const Text(
                              'QR DEMO',
                              style: TextStyle(fontSize: 9),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 12,
                        child: Row(
                          children: [
                            Expanded(flex: 65, child: Container(color: blue)),
                            const SizedBox(width: 2),
                            Expanded(flex: 35, child: Container(color: red)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
