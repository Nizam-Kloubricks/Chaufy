import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'completed_screen.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen>
    with SingleTickerProviderStateMixin {
  int _stage = 0;
  Timer? _timer;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  final List<String> _stages = [
    'Finding you a rider...',
    'Rider accepted! En route',
    'Rider arriving in 1 min 🔥',
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_stage < 2) {
        setState(() => _stage++);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          // Map area
          Expanded(
            child: Stack(
              children: [
                const MapPlaceholder(
                    showRoute: true, height: double.infinity),
                // Bike icon on map
                Positioned(
                  top: 130,
                  left: MediaQuery.of(context).size.width * 0.35,
                  child: ScaleTransition(
                    scale: _pulseAnim,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: AppColors.accent, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.accent.withOpacity(0.3),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text('🏍️',
                            style: TextStyle(fontSize: 20)),
                      ),
                    ),
                  ),
                ),
                // Status badge
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.surface.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _stage == 2
                              ? AppColors.accent.withOpacity(0.5)
                              : AppColors.red.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GlowDot(
                            color:
                                _stage == 2 ? AppColors.accent : AppColors.red,
                            size: 10,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            _stages[_stage],
                            style: GoogleFonts.spaceGrotesk(
                              color: AppColors.text,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Driver info panel
          Container(
            decoration: const BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            padding: const EdgeInsets.all(20),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  // Driver card
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: const Icon(Icons.person_rounded,
                            color: AppColors.muted, size: 32),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Suresh Kumar',
                              style: GoogleFonts.spaceGrotesk(
                                color: AppColors.text,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Row(
                              children: [
                                const Icon(Icons.star_rounded,
                                    color: AppColors.accent, size: 16),
                                const SizedBox(width: 4),
                                Text('4.9',
                                    style: GoogleFonts.spaceGrotesk(
                                        color: AppColors.text, fontSize: 13)),
                                Text('  •  1,234 trips',
                                    style: GoogleFonts.spaceGrotesk(
                                        color: AppColors.muted,
                                        fontSize: 13)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('PLATE',
                              style: GoogleFonts.spaceGrotesk(
                                  color: AppColors.muted,
                                  fontSize: 10,
                                  letterSpacing: 1)),
                          Text('AP 16 BK 4567',
                              style: GoogleFonts.spaceGrotesk(
                                color: AppColors.text,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              )),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Info row
                  Row(
                    children: [
                      _InfoPill(label: 'Distance', value: '5.2 km'),
                      const SizedBox(width: 10),
                      _InfoPill(label: 'ETA', value: '~14 min'),
                      const SizedBox(width: 10),
                      _InfoPill(label: 'Fare', value: '₹35'),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Action buttons
                  Row(
                    children: [
                      _ActionBtn(
                        icon: Icons.phone_rounded,
                        label: 'Call',
                        onTap: () {},
                      ),
                      const SizedBox(width: 10),
                      _ActionBtn(
                        icon: Icons.chat_rounded,
                        label: 'Message',
                        onTap: () {},
                      ),
                      const SizedBox(width: 10),
                      _ActionBtn(
                        icon: Icons.close_rounded,
                        label: 'Cancel',
                        onTap: () => Navigator.of(context)
                            .pushReplacement(MaterialPageRoute(
                          builder: (_) => const CompletedScreen(),
                        )),
                        isDestructive: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // SOS
                  GestureDetector(
                    onTap: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                          builder: (_) => const CompletedScreen()),
                    ),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: AppColors.red.withOpacity(0.3)),
                      ),
                      child: Center(
                        child: Text(
                          '🚨  SOS Emergency',
                          style: GoogleFonts.spaceGrotesk(
                            color: AppColors.red,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final String label, value;
  const _InfoPill({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(label,
                style: GoogleFonts.spaceGrotesk(
                    color: AppColors.muted, fontSize: 11)),
            const SizedBox(height: 4),
            Text(value,
                style: GoogleFonts.spaceGrotesk(
                  color: AppColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                )),
          ],
        ),
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  const _ActionBtn({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: isDestructive
                ? AppColors.red.withOpacity(0.1)
                : AppColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isDestructive
                  ? AppColors.red.withOpacity(0.3)
                  : AppColors.border,
            ),
          ),
          child: Column(
            children: [
              Icon(icon,
                  color: isDestructive ? AppColors.red : AppColors.text,
                  size: 20),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.spaceGrotesk(
                  color: isDestructive ? AppColors.red : AppColors.text,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
