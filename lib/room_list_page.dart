import 'package:material_ui/material_ui.dart';
import 'theme.dart';
import 'widgets.dart';

class Room {
  final String name;
  final String type; // Standard / Deluxe / Suite
  final int price;
  final String image;
  final String description;
  final List<String> facilities;
  final String bed;
  final int size;
  final int guests;
  final String policy;
  const Room({
    required this.name,
    required this.type,
    required this.price,
    required this.image,
    required this.description,
    required this.facilities,
    required this.bed,
    required this.size,
    required this.guests,
    required this.policy,
  });
}

const _rooms = <Room>[
  Room(
    name: 'Standard Queen Room',
    type: 'Standard',
    price: 180,
    image:
    'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=800',
    description: 'A cosy room with a queen bed, ideal for solo travellers.',
    facilities: ['Wi-Fi'],
    bed: '1 Queen bed',
    size: 24,
    guests: 2,
    policy: 'Free cancellation up to 48 hours before check-in.',
  ),
  Room(
    name: 'Deluxe Garden View',
    type: 'Deluxe',
    price: 260,
    image:
    'https://images.unsplash.com/photo-1618773928121-c32242e63f39?w=800',
    description: 'Spacious room overlooking the tropical garden.',
    facilities: ['Wi-Fi', 'Breakfast'],
    bed: '1 King bed',
    size: 32,
    guests: 2,
    policy: 'Free cancellation up to 72 hours before check-in.',
  ),
  Room(
    name: 'Deluxe Pool View',
    type: 'Deluxe',
    price: 320,
    image:
    'https://images.unsplash.com/photo-1590490360182-c33d57733427?w=800',
    description: 'Wake up to a view of the infinity pool and the bay.',
    facilities: ['Wi-Fi', 'Breakfast', 'Pool'],
    bed: '1 King bed',
    size: 35,
    guests: 3,
    policy: 'Free cancellation up to 72 hours before check-in.',
  ),
  Room(
    name: 'Family Suite',
    type: 'Suite',
    price: 450,
    image:
    'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=800',
    description: 'Two bedrooms and a living area, perfect for families.',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking'],
    bed: '1 King + 2 Single beds',
    size: 58,
    guests: 5,
    policy: 'Free cancellation up to 5 days before check-in.',
  ),
  Room(
    name: 'Executive Suite',
    type: 'Suite',
    price: 580,
    image:
    'https://images.unsplash.com/photo-1578683010236-d716f9a3f461?w=800',
    description: 'Premium suite with a work desk, lounge and bay view.',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Pool'],
    bed: '1 King bed',
    size: 65,
    guests: 3,
    policy: 'Free cancellation up to 5 days before check-in.',
  ),
  Room(
    name: 'Presidential Suite',
    type: 'Suite',
    price: 780,
    image:
    'https://images.unsplash.com/photo-1591088398332-8a7791972843?w=800',
    description: 'Our finest suite with a private terrace and butler service.',
    facilities: ['Wi-Fi', 'Breakfast', 'Parking', 'Pool'],
    bed: '2 King beds',
    size: 110,
    guests: 4,
    policy: 'Non-refundable within 7 days of check-in.',
  ),
];

const _facilityIcons = <String, IconData>{
  'Wi-Fi': Icons.wifi,
  'Breakfast': Icons.free_breakfast,
  'Parking': Icons.local_parking,
  'Pool': Icons.pool,
};

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  String _roomType = 'All'; // Radio buttons
  double _maxPrice = 800; // Slider
  final Map<String, bool> _facilities = {
    'Wi-Fi': false,
    'Breakfast': false,
    'Parking': false,
    'Pool': false,
  }; // Checkboxes

  List<Room> get _filtered => _rooms.where((r) {
    if (_roomType != 'All' && r.type != _roomType) return false;
    if (r.price > _maxPrice) return false;
    for (final e in _facilities.entries) {
      if (e.value && !r.facilities.contains(e.key)) return false;
    }
    return true;
  }).toList();

  @override
  Widget build(BuildContext context) {
    final rooms = _filtered;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Rooms'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      bottomNavigationBar: const HotelBottomNav(currentIndex: 1),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _filterCard(),
          const SizedBox(height: 16),
          Text('${rooms.length} room(s) found',
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 12),
          if (rooms.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Column(
                children: [
                  Icon(Icons.search_off, size: 56, color: AppColors.textMuted),
                  SizedBox(height: 8),
                  Text('No rooms match your filters.',
                      style: TextStyle(color: AppColors.textMuted)),
                ],
              ),
            )
          else
            LayoutBuilder(builder: (context, c) {
              final cols = c.maxWidth >= 800 ? 2 : 1;
              final w = (c.maxWidth - 16 * (cols - 1)) / cols;
              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  for (final r in rooms)
                    SizedBox(width: w, child: _roomCard(r)),
                ],
              );
            }),
        ],
      ),
    );
  }

  // ---------- Filters: Radio + Slider + Checkbox inside an ExpansionTile ----------
  Widget _filterCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: true,
        leading: const Icon(Icons.tune, color: AppColors.primary),
        title: const Text('Filter rooms',
            style: TextStyle(fontWeight: FontWeight.bold)),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Room type',
              style: TextStyle(fontWeight: FontWeight.w600)),
          Wrap(
            children: [
              for (final t in ['All', 'Standard', 'Deluxe', 'Suite'])
                SizedBox(
                  width: 150,
                  child: RadioListTile<String>(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    activeColor: AppColors.primary,
                    title: Text(t),
                    value: t,
                    groupValue: _roomType,
                    onChanged: (v) => setState(() => _roomType = v!),
                  ),
                ),
            ],
          ),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Max price per night',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              Text('RM ${_maxPrice.round()}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary)),
            ],
          ),
          Slider(
            min: 100,
            max: 800,
            divisions: 14,
            value: _maxPrice,
            label: 'RM ${_maxPrice.round()}',
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _maxPrice = v),
          ),
          const Divider(),
          const Text('Additional facilities',
              style: TextStyle(fontWeight: FontWeight.w600)),
          Wrap(
            children: [
              for (final f in _facilities.keys)
                SizedBox(
                  width: 170,
                  child: CheckboxListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    activeColor: AppColors.primary,
                    secondary: Icon(_facilityIcons[f],
                        size: 20, color: AppColors.accent),
                    title: Text(f),
                    value: _facilities[f],
                    onChanged: (v) => setState(() => _facilities[f] = v!),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------- Room card with Expansion Panel ----------
  Widget _roomCard(Room r) {
    return Card(
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              NetImage(r.image, height: 180),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text('RM ${r.price} / night',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(r.name,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    Chip(
                      label: Text(r.type),
                      visualDensity: VisualDensity.compact,
                      backgroundColor: const Color(0x1A2A7DE1),
                      side: BorderSide.none,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(r.description,
                    style: const TextStyle(color: AppColors.textMuted)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (final f in r.facilities)
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Tooltip(
                          message: f,
                          child: Icon(_facilityIcons[f],
                              size: 22, color: AppColors.secondary),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          ExpansionTile(
            title: const Text('Room details & facilities',
                style: TextStyle(fontWeight: FontWeight.w600)),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _detail(Icons.king_bed_outlined, r.bed),
              _detail(Icons.square_foot, '${r.size} sqm'),
              _detail(Icons.people_outline, 'Up to ${r.guests} guests'),
              _detail(Icons.check_circle_outline,
                  'Includes: ${r.facilities.join(', ')}'),
              _detail(Icons.policy_outlined, r.policy),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: ElevatedButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${r.name} selected')),
              ),
              child: const Text('Select Room'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detail(IconData icon, String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.accent),
        const SizedBox(width: 10),
        Expanded(child: Text(text)),
      ],
    ),
  );
}