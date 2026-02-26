import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'select_vehicle_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  static const List<_RideHistory> _rides = [
    _RideHistory('Today, 9:41 AM', 'VJA Station', 'Kondapalli Fort',
        '🏍️ Bike', '₹35', true),
    _RideHistory('Yesterday, 3:20 PM', 'Benz Circle', 'Krishna Lanka',
        '🛺 Auto', '₹78', true),
    _RideHistory('22 Feb, 11:00 AM', 'Kanaka Durga Temple',
        'Prakasam Barrage', '🏍️ Bike', '₹22', true),
    _RideHistory('20 Feb, 7:30 PM', 'Old Town', 'NTR Beach', '🛺 Auto',
        '₹55', false),
    _RideHistory('18 Feb, 9:00 AM', 'Indira Gandhi Zoo', 'Vijayawada Bus Stand',
        '🏍️ Bike', '₹40', true),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Text(
                'Your Rides',
                style: GoogleFonts.spaceGrotesk(
                  color: AppColors.text,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
              ),
            ),

            // Stats row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _StatCard(label: 'Total Rides', value: '47'),
                  const SizedBox(width: 10),
                  _StatCard(label: 'This Month', value: '8'),
                  const SizedBox(width: 10),
                  _StatCard(label: 'Total Saved', value: '₹120'),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _rides.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) => _RideCard(
                  ride: _rides[i],
                  onRebook: () => Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => const SelectVehicleScreen()),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RideHistory {
  final String date, from, to, type, fare;
  final bool completed;
  const _RideHistory(
      this.date, this.from, this.to, this.type, this.fare, this.completed);
}

class _StatCard extends StatelessWidget {
  final String label, value;
  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: GoogleFonts.spaceGrotesk(
                color: AppColors.accent,
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.spaceGrotesk(
                  color: AppColors.muted, fontSize: 11),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _RideCard extends StatelessWidget {
  final _RideHistory ride;
  final VoidCallback onRebook;
  const _RideCard({required this.ride, required this.onRebook});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Text(
                ride.date,
                style: GoogleFonts.spaceGrotesk(
                    color: AppColors.muted, fontSize: 12),
              ),
              const Spacer(),
              StatusBadge(
                label: ride.completed ? 'completed' : 'cancelled',
                success: ride.completed,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ride.from,
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.text,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        ride.type,
                        style: GoogleFonts.spaceGrotesk(
                            color: AppColors.muted, fontSize: 13),
                      ),
                    ),
                    Text(
                      ride.to,
                      style: GoogleFonts.spaceGrotesk(
                        color: AppColors.text,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    ride.fare,
                    style: GoogleFonts.spaceGrotesk(
                      color: AppColors.accent,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  if (ride.completed)
                    GestureDetector(
                      onTap: onRebook,
                      child: Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: AppColors.accent.withOpacity(0.4)),
                        ),
                        child: Text(
                          'Rebook',
                          style: GoogleFonts.spaceGrotesk(
                            color: AppColors.accent,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
