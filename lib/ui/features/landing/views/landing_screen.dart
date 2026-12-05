import 'package:flutter/material.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';
import 'package:pixel_study/ui/core/widgets/pixel_art_painters.dart';
import 'package:pixel_study/ui/core/widgets/pixel_button.dart';

/// Cozy pixel-art Landing Page for PixelStudy.
class LandingScreen extends StatefulWidget {
  const LandingScreen({
    super.key,
    required this.onGetStarted,
    required this.onSignInAs,
  });

  final VoidCallback onGetStarted;
  final ValueChanged<String> onSignInAs;

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ambientController;

  @override
  void initState() {
    super.initState();
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ambientController.dispose();
    super.dispose();
  }

  Future<void> _showMockSignInDialog() async {
    final nameController = TextEditingController(text: 'Pixel Learner');
    final result = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Row(
            children: [
              PixelCatMascot(pose: PixelCatPose.reading, size: 38),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: PixelColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Frontend preview mode — no account or password required.',
                style: TextStyle(
                  fontSize: 13,
                  color: PixelColors.textSecondary,
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Learner Name',
                  filled: true,
                  fillColor: PixelColors.background,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: PixelColors.cardBorder),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: PixelColors.cardBorder),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            PixelButton(
              label: 'Continue',
              height: 40,
              horizontalPadding: 18,
              fontSize: 14,
              onPressed: () {
                final trimmed = nameController.text.trim();
                Navigator.of(context).pop(
                  trimmed.isEmpty ? 'Pixel Learner' : trimmed,
                );
              },
            ),
          ],
        );
      },
    );
    nameController.dispose();

    if (result != null && mounted) {
      widget.onSignInAs(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Full-bleed pixel scenery backdrop
          AnimatedBuilder(
            animation: _ambientController,
            builder: (context, _) {
              return CustomPaint(
                painter: LandingBackdropPainter(
                  petalPhase: _ambientController.value,
                ),
              );
            },
          ),
          // Foreground UI
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 26,
                            vertical: 24,
                          ),
                          child: IntrinsicHeight(
                            child: Column(
                              children: [
                                const SizedBox(height: 18),
                                const PixelStudyWordmark(scale: 1.0),
                                const SizedBox(height: 12),
                                const Text(
                                  'Study smarter,\nremember longer.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 18,
                                    height: 1.35,
                                    fontWeight: FontWeight.w600,
                                    color: PixelColors.textPrimary,
                                  ),
                                ),
                                const Spacer(),
                                const SizedBox(height: 52),
                                // Reading cat mascot sitting in the meadow
                                AnimatedBuilder(
                                  animation: _ambientController,
                                  builder: (context, child) {
                                    final bob =
                                        (_ambientController.value - 0.5) * 4.0;
                                    return Transform.translate(
                                      offset: Offset(0, bob),
                                      child: child,
                                    );
                                  },
                                  child: const Align(
                                    alignment: Alignment(0.32, 0),
                                    child: PixelCatMascot(
                                      pose: PixelCatPose.reading,
                                      size: 112,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                PixelButton(
                                  label: 'Get Started',
                                  fullWidth: true,
                                  height: 54,
                                  fontSize: 17,
                                  variant: PixelButtonVariant.primary,
                                  onPressed: widget.onGetStarted,
                                ),
                                const SizedBox(height: 14),
                                PixelButton(
                                  label: 'I have an account',
                                  fullWidth: true,
                                  height: 52,
                                  fontSize: 16,
                                  variant: PixelButtonVariant.secondary,
                                  onPressed: _showMockSignInDialog,
                                ),
                                const SizedBox(height: 12),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
