import 'package:akashmaroliportfolio/core/theme/app_theme_color.dart';
import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({
    super.key,

  });

  @override
  Widget build(BuildContext context) {
    final breakpoints = ResponsiveBreakpoints.of(context);
    final isMobile = breakpoints.isMobile;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: isMobile ? 40 : 60,
      ),
      decoration: BoxDecoration(
        color: AppThemeColor.appThemeBackgroundColor,
        border: Border(
          top: BorderSide(
            color: Colors.grey.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          // Logo
          Text(
            'AKASH MAROLI',
            style: TextStyle(
              fontSize: isMobile ? 28 : 32,
              fontWeight: FontWeight.bold,
              color: AppThemeColor.appThemeColor,
              letterSpacing: 2,
            ),
          ),
          SizedBox(height: isMobile ? 24 : 32),
          
          // Contact Information
          Wrap(
            alignment: WrapAlignment.center,
            spacing: isMobile ? 20 : 40,
            runSpacing: 12,
            children: [
              _buildContactInfo(
                icon: Icons.email_outlined,
                text: 'akashmaroli2000@gmail.com',
                isMobile: isMobile,
              ),
              _buildContactInfo(
                icon: Icons.phone_outlined,
                text: '+91 8330836077',
                isMobile: isMobile,
              ),
            ],
          ),
          
          SizedBox(height: isMobile ? 32 : 40),
          
          // Divider
          Container(
            height: 1,
            color: Colors.grey.withOpacity(0.1),
          ),
          
          SizedBox(height: isMobile ? 20 : 24),
          
          // Copyright
          Text(
            'Developed by @AkashMaroli - Flutter Developer',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile ? 12 : 13,
              color: AppThemeColor.appFadeTextColor.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavLink(String text, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 15,
            color: AppThemeColor.appFadeTextColor,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildContactInfo({
    required IconData icon,
    required String text,
    required bool isMobile,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: isMobile ? 16 : 18,
          color: AppThemeColor.appThemeColor,
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: isMobile ? 13 : 14,
            color: AppThemeColor.appFadeTextColor,
          ),
        ),
      ],
    );
  }
}