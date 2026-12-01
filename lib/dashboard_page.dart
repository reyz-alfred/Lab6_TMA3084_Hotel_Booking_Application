import 'package:material_ui/material_ui.dart';
import 'theme.dart';
import 'widgets.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _formKey = GlobalKey<FormState>();
  final _guestName = TextEditingController();
  late DateTime _checkIn;
  late DateTime _checkOut;
  int _guests = 1;

  static const _bannerUrl =
      'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=1200';

  @override
  void initState() {
    super.initState();
    final today = DateUtils.dateOnly(DateTime.now());
    _checkIn = today;
    _checkOut = today.add(const Duration(days: 1));
  }

  @override
  void dispose() {
    _guestName.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isCheckIn}) async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      helpText: isCheckIn ? 'SELECT CHECK-IN DATE' : 'SELECT CHECK-OUT DATE',
      initialDate: isCheckIn ? _checkIn : _checkOut,
      firstDate: isCheckIn ? today : _checkIn,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked == null) return;
    setState(() {
      if (isCheckIn) {
        _checkIn = picked;
        if (!_checkOut.isAfter(_checkIn)) {
          _checkOut = _checkIn.add(const Duration(days: 1));
        }
      } else {
        _checkOut = picked;
      }
    });
  }

  void _book() {
    if (!_formKey.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    if (!_checkOut.isAfter(_checkIn)) {
      messenger.showSnackBar(const SnackBar(
          content: Text('Check-out must be after check-in')));
      return;
    }
    final nights = _checkOut.difference(_checkIn).inDays;
    messenger.showSnackBar(SnackBar(
      content: Text(
          'Booking request sent for ${_guestName.text.trim()} - $nights night(s)'),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final nights = _checkOut.difference(_checkIn).inDays;
    return Scaffold(
      bottomNavigationBar: const HotelBottomNav(currentIndex: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _header(),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _bookingCard(nights),
                      const SizedBox(height: 24),
                      _sectionTitle('Explore'),
                      const SizedBox(height: 12),
                      _quickActions(),
                      const SizedBox(height: 24),
                      _sectionTitle('Hotel information'),
                      const SizedBox(height: 12),
                      _infoCard(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return SizedBox(
      height: 300,
      child: Stack(
        children: [
          const Positioned.fill(child: NetImage(_bannerUrl)),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x33000000), Color(0xDD0D3B66)],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Welcome back,',
                                style: TextStyle(color: Color(0xCCFFFFFF))),
                            Text('Guest',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        CircleAvatar(
                          backgroundColor: const Color(0x33FFFFFF),
                          child: IconButton(
                            icon: const Icon(Icons.notifications_none,
                                color: Colors.white),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Azure Bay Resort',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        const Row(
                          children: [
                            Icon(Icons.location_on,
                                size: 16, color: AppColors.accent),
                            SizedBox(width: 4),
                            Text('Kuching, Sarawak',
                                style: TextStyle(color: Colors.white)),
                            SizedBox(width: 16),
                            Icon(Icons.star,
                                size: 16, color: AppColors.accent),
                            SizedBox(width: 4),
                            Text('4.8 (1,250 reviews)',
                                style: TextStyle(color: Colors.white)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) => Text(text,
      style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.textDark));

  Widget _bookingCard(int nights) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle('Book your stay'),
              const SizedBox(height: 16),
              TextFormField(
                key: const Key('guestName'),
                controller: _guestName,
                decoration: const InputDecoration(
                  labelText: 'Guest name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Guest name is required'
                    : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _dateTile('Check-in', _checkIn,
                          () => _pickDate(isCheckIn: true)),
                  const SizedBox(width: 12),
                  _dateTile('Check-out', _checkOut,
                          () => _pickDate(isCheckIn: false)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(Icons.people_outline,
                      color: AppColors.secondary),
                  const SizedBox(width: 8),
                  const Text('Guests',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: _guests > 1
                        ? () => setState(() => _guests--)
                        : null,
                  ),
                  Text('$_guests',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: _guests < 8
                        ? () => setState(() => _guests++)
                        : null,
                  ),
                ],
              ),
              Text(
                nights > 0
                    ? '$nights night(s) - $_guests guest(s)'
                    : 'Check-out must be after check-in',
                style: TextStyle(
                    color: nights > 0 ? AppColors.textMuted : Colors.red),
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _book, child: const Text('Book Now')),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  foregroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () => Navigator.pushNamed(context, '/rooms'),
                icon: const Icon(Icons.bed_outlined),
                label: const Text('Browse available rooms'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dateTile(String label, DateTime date, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textMuted)),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.calendar_month,
                      size: 18, color: AppColors.secondary),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(fmtDate(date),
                        overflow: TextOverflow.ellipsis,
                        style:
                        const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _quickActions() {
    final items = [
      (Icons.bed_rounded, 'Rooms'),
      (Icons.restaurant, 'Dining'),
      (Icons.spa, 'Spa'),
      (Icons.pool, 'Pool'),
      (Icons.fitness_center, 'Gym'),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final item in items)
          InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              if (item.$2 == 'Rooms') {
                Navigator.pushNamed(context, '/rooms');
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item.$2} - coming soon')),
                );
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Icon(item.$1, color: AppColors.primary),
                  ),
                  const SizedBox(height: 6),
                  Text(item.$2, style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _infoCard() {
    Widget row(IconData icon, String title, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.accent),
          const SizedBox(width: 12),
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.w600)),
          const Spacer(),
          Text(value, style: const TextStyle(color: AppColors.textMuted)),
        ],
      ),
    );
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          children: [
            row(Icons.login, 'Check-in time', '2:00 PM'),
            const Divider(height: 1),
            row(Icons.logout, 'Check-out time', '12:00 PM'),
            const Divider(height: 1),
            row(Icons.phone_outlined, 'Reception', '+60 82-123 456'),
            const Divider(height: 1),
            row(Icons.wifi, 'Free Wi-Fi', 'All areas'),
          ],
        ),
      ),
    );
  }
}