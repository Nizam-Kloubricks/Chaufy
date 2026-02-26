import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'confirm_ride_screen.dart';

class SelectVehicleScreen extends StatefulWidget {
  const SelectVehicleScreen({super.key});

  @override
  State<SelectVehicleScreen> createState() => _SelectVehicleScreenState();
}

class _SelectVehicleScreenState extends State<SelectVehicleScreen> {
  String _selected = 'bike';

  final List<_Vehicle> _vehicles = const [
    _Vehicle(
      id: 'bike',
      emoji: '🏍️',
      name: 'Bike',
      desc: '1 passenger • Fastest',
      price: '₹35',
      eta: '2 min',
    ),
    _Vehicle(
      id: 'auto',
      emoji: '🛺',
      name: 'Auto',
      desc: '3 passengers • Comfortable',
      price: '₹65',
      eta: '4 min',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          // App bar
          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: AppColors.text, size: 18),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    'Choose Vehicle',
                    style: GoogleFonts.spaceGrotesk(
                      color: AppColors.text,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Map with route
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Stack(
                children: [
                  const MapPlaceholder(showRoute: true, height: double.infinity),
                  // Route info overlay
                  Positioned(
                    top: 12,
                    left: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surface.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('FROM',
                                    style: GoogleFonts.spaceGrotesk(
                                        color: AppColors.muted, fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1)),
                                Text('VJA Station',
                                    style: GoogleFonts.spaceGrotesk(
                                        color: AppColors.text,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                          Container(width: 1, height: 30, color: AppColors.border),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('TO',
                                    style: GoogleFonts.spaceGrotesk(
                                        color: AppColors.muted, fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1)),
                                Text('Kondapalli Fort',
                                    style: GoogleFonts.spaceGrotesk(
                                        color: AppColors.text,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Distance badge
                  Positioned(
                    bottom: 12,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surface.withOpacity(0.95),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          '5.2 km  •  ~18 min drive',
                          style: GoogleFonts.spaceGrotesk(
                              color: AppColors.muted, fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom sheet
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
                const SectionLabel('Available rides'),
                const SizedBox(height: 14),
                ..._vehicles.map((v) => _VehicleCard(
                      vehicle: v,
                      isSelected: _selected == v.id,
                      onTap: () => setState(() => _selected = v.id),
                    )),
                const SizedBox(height: 4),
                AccentButton(
                  label: 'Book ${_vehicles.firstWhere((v) => v.id == _selected).name}  →',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => ConfirmRideScreen(
                            vehicleId: _selected)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Vehicle {
  final String id, emoji, name, desc, price, eta;
  const _Vehicle({
    required this.id,
    required this.emoji,
    required this.name,
    required this.desc,
    required this.price,
    required this.eta,
  });
}

class _VehicleCard extends StatelessWidget {
  final _Vehicle vehicle;
  final bool isSelected;
  final VoidCallback onTap;

  const _VehicleCard({
    required this.vehicle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.accent.withOpacity(0.08)
              : AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.accent : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.accent.withOpacity(0.2)
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(vehicle.emoji,
                    style: const TextStyle(fontSize: 32)),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vehicle.name,
                    style: GoogleFonts.spaceGrotesk(
                      color: AppColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    vehicle.desc,
                    style: GoogleFonts.spaceGrotesk(
                        color: AppColors.muted, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'ETA ${vehicle.eta}',
                    style: GoogleFonts.spaceGrotesk(
                      color: AppColors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              vehicle.price,
              style: GoogleFonts.spaceGrotesk(
                color: isSelected ? AppColors.accent : AppColors.text,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
