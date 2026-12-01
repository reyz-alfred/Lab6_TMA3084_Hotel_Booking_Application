import 'package:material_ui/material_ui.dart';
import 'theme.dart';

/// Format a date as "5 Dec 2026" (no extra packages needed).
String fmtDate(DateTime d) {
  const m = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  return '${d.day} ${m[d.month - 1]} ${d.year}';
}

/// Network image with loading + error fallback (so the UI never breaks).
class NetImage extends StatelessWidget {
  final String url;
  final double? height;
  const NetImage(this.url, {super.key, this.height});

  Widget _box(Widget child) => Container(
        height: height,
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.gradient),
        alignment: Alignment.center,
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (ctx, child, progress) => progress == null
          ? child
          : _box(const CircularProgressIndicator(
              strokeWidth: 2, color: Colors.white)),
      errorBuilder: (ctx, e, s) =>
          _box(const Icon(Icons.hotel, size: 48, color: Colors.white70)),
    );
  }
}

/// Shared layout for the Signup and Login pages.
class AuthScaffold extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget child;
  const AuthScaffold({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.gradient),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 38,
                      backgroundColor: AppColors.accent,
                      child: Icon(icon, size: 38, color: AppColors.primary),
                    ),
                    const SizedBox(height: 16),
                    Text(title,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Color(0xCCFFFFFF))),
                    const SizedBox(height: 24),
                    Card(
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24)),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: child,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Bottom navigation shared by Dashboard and Room List.
class HotelBottomNav extends StatelessWidget {
  final int currentIndex;
  const HotelBottomNav({super.key, required this.currentIndex});

  void _logoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log out?'),
        content: const Text('You will return to the login page.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushNamedAndRemoveUntil(
                  context, '/login', (route) => false);
            },
            child: const Text('Log out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textMuted,
      onTap: (i) {
        if (i == currentIndex) return;
        if (i == 0) {
          Navigator.pushReplacementNamed(context, '/dashboard');
        } else if (i == 1) {
          Navigator.pushReplacementNamed(context, '/rooms');
        } else {
          _logoutDialog(context);
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.bed_rounded), label: 'Rooms'),
        BottomNavigationBarItem(
            icon: Icon(Icons.logout_rounded), label: 'Logout'),
      ],
    );
  }
}
