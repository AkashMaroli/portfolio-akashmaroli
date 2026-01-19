import 'package:akashmaroliportfolio/core/theme/app_theme_color.dart';
import 'package:flutter/material.dart';

class DesktopHeader extends StatelessWidget {
  const DesktopHeader({
    super.key,
    required this.onNavigate,
    required this.homeKey,
    required this.serviceKey,
    required this.aboutKey,
    required this.projectsKey,
    required this.contactKey,
  });

  final void Function(GlobalKey) onNavigate;
  final GlobalKey homeKey;
  final GlobalKey serviceKey;
  final GlobalKey aboutKey;
  final GlobalKey projectsKey;
  final GlobalKey contactKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 80),
      decoration: BoxDecoration(
        color: AppThemeColor.appThemeBackgroundColor,
        border: Border(
          bottom: BorderSide(color: Colors.grey.withOpacity(0.1), width: 1),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          const Text(
            '.Dev',
            style: TextStyle(
              color: AppThemeColor.appThemeColor,
              fontWeight: FontWeight.bold,
              fontSize: 24,
              letterSpacing: 2,
            ),
          ),

          // Navigation Links
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _NavButton('Home', () => onNavigate(homeKey)),
              _NavButton('Services', () => onNavigate(serviceKey)),
              _NavButton('About me', () => onNavigate(aboutKey)),
              _NavButton('Portfolio', () => onNavigate(projectsKey)),
              _NavButton('Contact me', () => onNavigate(contactKey)),
            ],
          ),

          // Hire Me Button
          ElevatedButton(
            onPressed: () => onNavigate(contactKey),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppThemeColor.appThemeColor,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              minimumSize: const Size(0, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Hire Me',
              style: TextStyle(
                color: AppThemeColor.appTextColor,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatefulWidget {
  const _NavButton(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;

  @override
  State<_NavButton> createState() => _NavButtonState();
}

class _NavButtonState extends State<_NavButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            widget.label,
            style: TextStyle(
              fontSize: 15,
              color:
                  _isHovered
                      ? AppThemeColor.appThemeColor
                      : AppThemeColor.appFadeTextColor,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
