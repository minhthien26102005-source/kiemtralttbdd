import 'package:material_ui/material_ui.dart';

import 'HomeView.dart' show StudentModel;

class StudentDetail extends StatelessWidget {
  const StudentDetail({super.key});

  static const blue = Color(0xff216b85);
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

    // Thẻ trong ảnh đề rộng 596, cao 354. Co cả thẻ theo cùng một tỷ lệ.
    final inset = MediaQuery.sizeOf(context).shortestSide < 360 ? 10.0 : 16.0;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(inset),
            child: FittedBox(
              child: Container(
                width: 420,
                height: 250,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xffeee7d7),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DefaultTextStyle(
                  style: const TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 15.5,
                    color: Colors.black,
                    height: 1.15,
                  ),
                  child: MediaQuery.withNoTextScaling(
                    child: Stack(
                      children: [
                        Positioned(
                          top: 13,
                          left: 78,
                          child: Row(
                            children: [
                              const Image(
                                image: AssetImage(
                                  'assets/images/originals/logo.png',
                                ),
                                width: 52,
                                height: 58,
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                width: 192,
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
                          left: 11,
                          top: 92,
                          child: Image(
                            image: AssetImage(student.image),
                            width: 102,
                            height: 134,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const Positioned(
                          left: 120,
                          right: 28,
                          top: 92,
                          child: Center(
                            child: Text(
                              'THẺ SINH VIÊN',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: blue,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 120,
                          right: 12,
                          top: 128,
                          child: field(
                            'Họ tên',
                            student.name.toUpperCase(),
                            bold: true,
                          ),
                        ),
                        Positioned(
                          left: 120,
                          right: 124,
                          top: 155,
                          bottom: 26,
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
                          right: 43,
                          bottom: 23,
                          child: Image(
                            image: AssetImage(student.qrImage),
                            width: 74,
                            height: 74,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          height: 12,
                          child: Row(
                            children: [
                              Expanded(flex: 64, child: Container(color: blue)),
                              const SizedBox(width: 2),
                              Expanded(flex: 36, child: Container(color: red)),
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
      ),
    );
  }
}
