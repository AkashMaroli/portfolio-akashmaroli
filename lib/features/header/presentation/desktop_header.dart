import 'package:akashmaroliportfolio/core/theme/app_theme_color.dart';
import 'package:flutter/material.dart';

class DesktopHeader extends StatelessWidget {
  const DesktopHeader({
    super.key,
    required this.onNavigate,
    required this.homeKey,
    required this.aboutKey,
    required this.projectsKey,
    required this.contactKey,
  });

  final void Function(GlobalKey) onNavigate;
  final GlobalKey homeKey;
  final GlobalKey aboutKey;
  final GlobalKey projectsKey;
  final GlobalKey contactKey;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppThemeColor.appThemeBackgroundColor,
      elevation: 0,

      /// 🔹 Entire header layout
      title: Row(
        children: [
          /// Left - Logo
          const Text(
            '.Dev',
            style: TextStyle(
              color: AppThemeColor.appThemeColor,
              fontWeight: FontWeight.bold,
            ),
          ),

          /// Center - Navigation
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _NavButton('Home', () => onNavigate(homeKey)),
                _NavButton('Services', () => onNavigate(homeKey)),
                _NavButton('About me', () => onNavigate(aboutKey)),
                _NavButton('Portfolio', () => onNavigate(projectsKey)),
                _NavButton('Contact me', () => onNavigate(contactKey)),
              ],
            ),
          ),
        ],
      ),

      /// Right - CTA Button
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Tooltip(message: 'Hire me',
            child: ElevatedButton(
              onPressed: () {
                // CTA action
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppThemeColor.appThemeColor,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              ),
              child: const Text('Hire Me',style: TextStyle(color: AppThemeColor.appTextColor),),
            ),
          ),
        ),
      ],
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: '$label Section',
      mouseCursor: MouseCursor.uncontrolled,
      child: TextButton(
        onPressed: onTap,
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.resolveWith<Color>((
            Set<WidgetState> states,
          ) {
            if (states.contains(WidgetState.hovered)) {
              return AppThemeColor.appThemeColor; // Color when hovered
            }
            return AppThemeColor.appTextColor; // Default color
          }),
        ),
        child: Text(label),
      ),
    );
  }
}
