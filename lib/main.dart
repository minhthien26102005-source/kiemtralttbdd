import 'package:material_ui/material_ui.dart';

import 'views/HomeView.dart';
import 'views/StudentDetail.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeView(),
        '/StudentDetail': (context) => const StudentDetail(),
      },
    );
  }
}
