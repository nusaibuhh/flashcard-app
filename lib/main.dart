import 'package:flutter/material.dart';
import 'package:pixel_study/ui/core/theme/pixel_theme.dart';
import 'package:pixel_study/ui/features/dashboard/view_models/dashboard_view_model.dart';
import 'package:pixel_study/ui/features/dashboard/views/dashboard_shell.dart';
import 'package:pixel_study/ui/features/landing/views/landing_screen.dart';

void main() {
  runApp(const PixelStudyApp());
}

/// Root widget for the PixelStudy frontend application.
class PixelStudyApp extends StatefulWidget {
  const PixelStudyApp({super.key});

  @override
  State<PixelStudyApp> createState() => _PixelStudyAppState();
}

class _PixelStudyAppState extends State<PixelStudyApp> {
  final DashboardViewModel _dashboardViewModel = DashboardViewModel();
  bool _showDashboard = false;

  @override
  void dispose() {
    _dashboardViewModel.dispose();
    super.dispose();
  }

  void _enterDashboard([String? displayName]) {
    if (displayName != null) {
      _dashboardViewModel.updateDisplayName(displayName);
    }
    _dashboardViewModel.selectNavIndex(0);
    setState(() => _showDashboard = true);
  }

  void _returnToLanding() {
    setState(() => _showDashboard = false);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PixelStudy',
      debugShowCheckedModeBanner: false,
      theme: PixelTheme.lightTheme,
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: _showDashboard
            ? DashboardShell(
                key: const ValueKey('dashboard'),
                viewModel: _dashboardViewModel,
                onReturnToLanding: _returnToLanding,
              )
            : LandingScreen(
                key: const ValueKey('landing'),
                onGetStarted: () => _enterDashboard(),
                onSignInAs: (name) => _enterDashboard(name),
              ),
      ),
    );
  }
}
