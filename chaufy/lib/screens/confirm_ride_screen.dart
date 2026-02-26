import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'tracking_screen.dart';

class ConfirmRideScreen extends StatefulWidget {
  final String vehicleId;
  const ConfirmRideScreen({super.key, required this.vehicleId});

  @override
  State<ConfirmRideScreen> createState() => _ConfirmRideScreenState();
}

class _ConfirmRideScreenState extends State<ConfirmRideScreen> {
  String _paymentMethod = 'cash';

  bool get isBike => widget.vehicleId == 'bike';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // App bar
            Padding(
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
                    'Confirm Ride',
                    style: GoogleFonts.spaceGrotesk(
                      color: AppColors.text,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Ride summary
                    AppCard(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 58,
                                height: 58,
                                decoration: BoxDecoration(
                                  color: AppColors.accent.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Center(
                                  child: Text(
                                    isBike ? '🏍️' : '🛺',
                                    style: const TextStyle(fontSize: 30),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${isBike ? "Bike" : "Auto"} Ride',
                                      style: GoogleFonts.spaceGrotesk(
                                        color: AppColors.text,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'Arrives in ~${isBike ? "2" : "4"} min',
                                      style: GoogleFonts.spaceGrotesk(
                                        color: AppColors.red,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                isBike ? '₹35' : '₹65',
                                style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.accent,
                                  fontSize: 26,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Divider(color: AppColors.border),
                          const SizedBox(height: 12),
                          _RoutePoint(
                              color: AppColors.red, label: 'VJA Station',
                              sub: 'Pickup point'),
                          const SizedBox(height: 8),
                          _RoutePoint(
                              color: AppColors.accent,
                              label: 'Kondapalli Fort',
                              sub: 'Drop point'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Payment method
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionLabel('Payment Method'),
                          const SizedBox(height: 14),
                          ...[
                            ('cash', '💵', 'Cash'),
                            ('upi', '🔵', 'UPI'),
                            ('card', '💳', 'Card'),
                          ].map((m) => _PaymentOption(
                                id: m.$1,
                                emoji: m.$2,
                                label: m.$3,
                                isSelected: _paymentMethod == m.$1,
                                onTap: () =>
                                    setState(() => _paymentMethod = m.$1),
                              )),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Coupon
                    AppCard(
                      child: Row(
                        children: [
                          const Text('🎟️', style: TextStyle(fontSize: 22)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text('Apply coupon code',
                                style: GoogleFonts.spaceGrotesk(
                                    color: AppColors.muted, fontSize: 14)),
                          ),
                          Text('Apply',
                              style: GoogleFonts.spaceGrotesk(
                                color: AppColors.accent,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              )),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Fare breakdown
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionLabel('Fare Breakdown'),
                          const SizedBox(height: 12),
                          _FareRow(label: 'Base Fare', value: '₹25'),
                          const SizedBox(height: 8),
                          _FareRow(
                              label: 'Distance (5.2km)',
                              value: isBike ? '₹10' : '₹40'),
                          const SizedBox(height: 8),
                          _FareRow(label: 'Tax (GST)', value: '₹0'),
                          const SizedBox(height: 12),
                          const Divider(color: AppColors.border),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Text(
                                'Total',
                                style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.text,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                isBike ? '₹35' : '₹65',
                                style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.accent,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: AccentButton(
                label: 'Confirm Booking ⚡',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const TrackingScreen()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoutePoint extends StatelessWidget {
  final Color color;
  final String label;
  final String sub;
  const _RoutePoint(
      {required this.color, required this.label, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: GoogleFonts.spaceGrotesk(
                    color: AppColors.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600)),
            Text(sub,
                style: GoogleFonts.spaceGrotesk(
                    color: AppColors.muted, fontSize: 12)),
          ],
        ),
      ],
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final String id, emoji, label;
  final bool isSelected;
  final VoidCallback onTap;
  const _PaymentOption({
    required this.id,
    required this.emoji,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accent.withOpacity(0.08) : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.accent : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.spaceGrotesk(
                  color: AppColors.text,
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ),
            if (isSelected)
              Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: AppColors.accent),
                child: const Icon(Icons.check,
                    color: AppColors.black, size: 14),
              ),
          ],
        ),
      ),
    );
  }
}

class _FareRow extends StatelessWidget {
  final String label, value;
  const _FareRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label,
            style: GoogleFonts.spaceGrotesk(
                color: AppColors.muted, fontSize: 14)),
        const Spacer(),
        Text(value,
            style: GoogleFonts.spaceGrotesk(
                color: AppColors.text, fontSize: 14)),
      ],
    );
  }
}
