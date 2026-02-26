import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'select_vehicle_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _dropController = TextEditingController();

  void _findRide() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SelectVehicleScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          // Header
          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good morning 👋',
                          style: GoogleFonts.spaceGrotesk(
                              color: AppColors.muted, fontSize: 13),
                        ),
                        Text(
                          'Rahul Kumar',
                          style: GoogleFonts.spaceGrotesk(
                            color: AppColors.text,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: AppColors.accent.withOpacity(0.3)),
                    ),
                    child: const Icon(Icons.person_rounded,
                        color: AppColors.accent, size: 26),
                  ),
                ],
              ),
            ),
          ),

          // Map area
          Expanded(
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: MapPlaceholder(showRoute: false, height: double.infinity),
                ),
                // Map controls
                Positioned(
                  right: 28,
                  bottom: 20,
                  child: Column(
                    children: [
                      _MapBtn(icon: Icons.add),
                      const SizedBox(height: 8),
                      _MapBtn(icon: Icons.my_location_rounded),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Booking panel
          Container(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionLabel('Where are you going?'),
                const SizedBox(height: 12),

                // Pickup field
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.red,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Current Location',
                        style: GoogleFonts.spaceGrotesk(
                            color: AppColors.text, fontSize: 15),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Drop field
                TextField(
                  controller: _dropController,
                  style: GoogleFonts.spaceGrotesk(
                      color: AppColors.text, fontSize: 15),
                  decoration: InputDecoration(
                    hintText: 'Enter destination...',
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.accent,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                AccentButton(label: 'Find a Ride  →', onTap: _findRide),
                const SizedBox(height: 14),

                // Quick chips
                Row(
                  children: [
                    _QuickChip(emoji: '🏠', label: 'Home', onTap: _findRide),
                    const SizedBox(width: 10),
                    _QuickChip(emoji: '💼', label: 'Work', onTap: _findRide),
                    const SizedBox(width: 10),
                    _QuickChip(
                        emoji: '🏥', label: 'Hospital', onTap: _findRide),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapBtn extends StatelessWidget {
  final IconData icon;
  const _MapBtn({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Icon(icon, color: AppColors.text, size: 20),
    );
  }
}

class _QuickChip extends StatelessWidget {
  final String emoji;
  final String label;
  final VoidCallback onTap;
  const _QuickChip(
      {required this.emoji, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Center(
            child: Text(
              '$emoji $label',
              style: GoogleFonts.spaceGrotesk(
                  color: AppColors.text, fontSize: 13),
            ),
          ),
        ),
      ),
    );
  }
}
