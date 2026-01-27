import 'dart:developer';

import 'package:akashmaroliportfolio/core/config/env.dart';
import 'package:akashmaroliportfolio/core/services/resume_services.dart';
import 'package:akashmaroliportfolio/core/theme/app_theme_color.dart';
import 'package:akashmaroliportfolio/core/utils/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final breakpoints = ResponsiveBreakpoints.of(context);
    final isMobile = breakpoints.isMobile;
    log(breakpoints.toString());
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: isMobile ? 40 : 60,
      ),
      color: AppThemeColor.appThemeBackgroundColor,
      child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 80),
            child: _buildContentSection(false),
          ),
        ),
        Expanded(child: _buildProfileImage(false)),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        _buildProfileImage(true),
        const SizedBox(height: 40),
        _buildContentSection(true),
      ],
    );
  }

  Widget _buildContentSection(bool isMobile) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          'Hi I am',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 18 : 24,
            color: AppThemeColor.appTextColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Akash Maroli',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 32 : 45,
            fontWeight: FontWeight.bold,
            color: AppThemeColor.appTextColor,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Flutter Developer',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 40 : 70,
            fontWeight: FontWeight.w900,
            fontFamily: 'Inter',
            color: AppThemeColor.appThemeColor,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 20),

        // Social Media Icons
        Wrap(
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          spacing: 8,
          children: [
            websiteConnection(
              icon: FontAwesomeIcons.instagram,
              url:AppEnv.instagramUrl,
            ),
            websiteConnection(
              icon: FontAwesomeIcons.github,
              url: AppEnv.githubUrl,
            ),
            websiteConnection(
              icon: FontAwesomeIcons.linkedinIn,
              url: AppEnv.linkedInUrl,
            ),
            websiteConnection(
              icon: FontAwesomeIcons.whatsapp,
              url:
                  AppEnv.whatsappUrl,
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Buttons
        Wrap(
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          spacing: 16,
          runSpacing: 16,
          children: [
            Tooltip(
              message: 'Hire me',
              margin: const EdgeInsets.only(top: 10),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppThemeColor.appThemeColor,
                  foregroundColor: Colors.black,
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 24 : 32,
                    vertical: isMobile ? 12 : 16,
                  ),
                  minimumSize: Size(isMobile ? 140 : 0, isMobile ? 50 : 55),
                ),
                child: const Text(
                  'Hire Me',
                  style: TextStyle(
                    color: AppThemeColor.appTextColor,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            Tooltip(
              message: 'Download CV',
              margin: const EdgeInsets.only(top: 10),
              child: ElevatedButton(
                onPressed: () {
                  ResumeService.downloadResume();
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    AppThemeColor.appThemeBackgroundColor,
                  ),
                  minimumSize: WidgetStateProperty.all(
                    Size(isMobile ? 140 : 0, isMobile ? 50 : 56),
                  ),
                  padding: WidgetStateProperty.all(
                    EdgeInsets.symmetric(
                      horizontal: isMobile ? 24 : 32,
                      vertical: isMobile ? 12 : 16,
                    ),
                  ),
                  side: WidgetStateProperty.resolveWith<BorderSide>((states) {
                    if (states.contains(WidgetState.hovered)) {
                      return BorderSide(
                        color: AppThemeColor.appThemeColor,
                        width: 1,
                      );
                    }
                    return BorderSide(
                      color: AppThemeColor.appTextColor,
                      width: 1,
                    );
                  }),
                ),
                child: const Text(
                  'Download CV',
                  style: TextStyle(
                    color: AppThemeColor.appTextColor,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),

        if (!isMobile) ...[const SizedBox(height: 40), _buildStatsSection()],

        if (isMobile) ...[const SizedBox(height: 40), _buildStatsSection()],
      ],
    );
  }

  Widget _buildProfileImage(bool isMobile) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppThemeColor.appThemeColor, width: 2),
        ),
        child: CircleAvatar(
          radius: isMobile ? 150 : 230,
          backgroundImage: const AssetImage(
            'assets/circular_profile_photo.png',
          ),
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildStatItem('2+', 'Experiences'),
          Container(
            height: 40,
            width: 1,
            color: Colors.grey.withOpacity(0.3),
            margin: const EdgeInsets.symmetric(horizontal: 24),
          ),
          _buildStatItem('10+', 'Project done'),
          Container(
            height: 40,
            width: 1,
            color: Colors.grey.withOpacity(0.3),
            margin: const EdgeInsets.symmetric(horizontal: 24),
          ),
          _buildStatItem('15+', 'Features Implemented'),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: TextStyle(
            color: AppThemeColor.appThemeColor,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: AppThemeColor.appFadeTextColor, fontSize: 14),
        ),
      ],
    );
  }

  Widget websiteConnection({required IconData icon, required String url}) {
    return IconButton(
      onPressed: () => launchExternalUrl(url),
      icon: FaIcon(icon),
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.hovered)) {
            return AppThemeColor.appThemeColor;
          }
          return const Color(0xFF1a1a1a);
        }),
        foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.hovered)) {
            return AppThemeColor.appTextColor;
          }
          return AppThemeColor.appFadeTextColor;
        }),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
    );
  }
}
