import 'package:flutter/material.dart';
import 'package:tala_ai/screens/tabs/chat_bot_tab.dart';
import 'package:tala_ai/screens/tabs/home_tab.dart';
import 'package:tala_ai/screens/tabs/map_tab.dart';
import 'package:tala_ai/screens/tabs/scan_tab.dart';
import 'package:tala_ai/screens/tabs/settings_tab.dart';
import 'package:tala_ai/screens/tabs/tabs_abstract.dart';
import 'package:liquid_glass_bottom_bar/liquid_glass_bottom_bar.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  int currentIndex = 0;

  late final List<Widget> _widgetOptions;

  @override
  void initState() {
    super.initState();

    _widgetOptions = [
      HomeTab(
        onNextTab: () {
          setState(() {
            currentIndex = 1;
          });
        },
      ),
      MapTab(),
      ScanTab(),
      ChatBotTab(),
      SettingsTab(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final currentTab = _widgetOptions[currentIndex];

    return Scaffold(
      appBar: currentTab is TabWithAppBar
          ? (currentTab as TabWithAppBar).tabAppBar(context)
          : null,
      body: currentTab,
      backgroundColor: Color(0xFFF6F1E9),
      extendBody: true,
      bottomNavigationBar: LiquidGlassBottomBar(
        // backgroundColor: Colors.transparent,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        activeColor: const Color(0xFFFF9A01),
        barBlurSigma: 2.5,
        activeBlurSigma: 5,
        margin: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 0.0),
        // showUnselectedLabels: false,
        items: const [
          LiquidGlassBottomBarItem(icon: (Icons.home), label: 'Home'),
          LiquidGlassBottomBarItem(icon: (Icons.map_outlined), label: 'Map'),
          LiquidGlassBottomBarItem(
            icon: (Icons.document_scanner),
            label: 'Scan',
          ),
          LiquidGlassBottomBarItem(icon: (Icons.chat), label: 'Chat'),
          LiquidGlassBottomBarItem(icon: Icons.settings, label: 'Settings'),
        ],
      ),
    );
  }
}
