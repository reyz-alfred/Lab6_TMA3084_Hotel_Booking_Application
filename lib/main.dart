import 'package:material_ui/material_ui.dart';
import 'dashboard_page.dart';
import 'login_page.dart';
import 'room_list_page.dart';
import 'signup_page.dart';
import 'theme.dart';

void main() => runApp(const HotelApp());

class HotelApp extends StatelessWidget {
  const HotelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Azure Bay Resort',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      initialRoute: '/signup',
      routes: {
        '/signup': (_) => const SignupPage(),
        '/login': (_) => const LoginPage(),
        '/dashboard': (_) => const DashboardPage(),
        '/rooms': (_) => const RoomListPage(),
      },
    );
  }
}
