import 'package:akashmaroliportfolio/core/services/resume_services.dart';
import 'package:akashmaroliportfolio/core/theme/app_theme_color.dart';
import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final breakpoints = ResponsiveBreakpoints.of(context);
    final isMobile = breakpoints.isMobile;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: isMobile ? 60 : 100,
      ),
      color: AppThemeColor.appThemeBackgroundColor,
      child: isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 4,
          child: _buildProfileImage(false),
        ),
        const SizedBox(width: 60),
        Expanded(
          flex: 6,
          child: _buildContentSection(false),
        ),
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

  Widget _buildProfileImage(bool isMobile) {
    return Center(
      child: Container(
        width: isMobile ? double.infinity : 400,
        height: isMobile ? 450 : 550,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: const DecorationImage(
            image: AssetImage('assets/profile_image.png'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildContentSection(bool isMobile) {
    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          'About Me',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 36 : 48,
            fontWeight: FontWeight.bold,
            color: AppThemeColor.appTextColor,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Flutter Developer & UI/UX Enthusiast',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 16 : 18,
            fontWeight: FontWeight.w500,
            color: AppThemeColor.appThemeColor,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'I am a passionate Flutter Developer with a keen eye for design. I specialize in building beautiful, high-performance mobile applications that provide seamless user experiences. With a strong foundation in Dart and the Flutter ecosystem, I transform complex requirements into intuitive, user-friendly apps.',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            height: 1.7,
            color: AppThemeColor.appFadeTextColor,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'My approach combines technical expertise with creative problem-solving. Whether it\'s a startup MVP or a large-scale enterprise application, I ensure code quality, scalability, and pixel-perfect implementation.',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            height: 1.7,
            color: AppThemeColor.appFadeTextColor,
          ),
        ),
        const SizedBox(height: 32),
        
        // Download CV Button
        Align(
          alignment: isMobile ? Alignment.center : Alignment.centerLeft,
          child: ElevatedButton(
            onPressed: () {
              ResumeService.downloadResume();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppThemeColor.appThemeColor,
              foregroundColor: Colors.black,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 32 : 40,
                vertical: isMobile ? 14 : 16,
              ),
              minimumSize: Size(isMobile ? 160 : 0, isMobile ? 50 : 55),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text(
              'Download CV',
              style: TextStyle(
                color: AppThemeColor.appTextColor,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        
        const SizedBox(height: 40),
        
        // Skills Progress Circles
        _buildSkillsSection(isMobile),
      ],
    );
  }

  Widget _buildSkillsSection(bool isMobile) {
    final skills = [
      SkillItem(percentage: 95, label: 'Flutter'),
      SkillItem(percentage: 90, label: 'Dart'),
      SkillItem(percentage: 85, label: 'UI/UX'),
      SkillItem(percentage: 80, label: 'Firebase'),
    ];

    return Wrap(
      spacing: isMobile ? 20 : 40,
      runSpacing: isMobile ? 20 : 40,
      alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
      children: skills.map((skill) => _buildCircularProgress(
        skill.percentage,
        skill.label,
        isMobile,
      )).toList(),
    );
  }

  Widget _buildCircularProgress(int percentage, String label, bool isMobile) {
    return SizedBox(
      width: isMobile ? 80 : 100,
      height: isMobile ? 80 : 100,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Circle
          SizedBox(
            width: isMobile ? 80 : 100,
            height: isMobile ? 80 : 100,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: isMobile ? 6 : 8,
              backgroundColor: const Color(0xFF2a2a2a),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF2a2a2a),
              ),
            ),
          ),
          // Progress Circle
          SizedBox(
            width: isMobile ? 80 : 100,
            height: isMobile ? 80 : 100,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: percentage / 100),
              duration: const Duration(milliseconds: 1500),
              curve: Curves.easeInOut,
              builder: (context, value, child) {
                return CircularProgressIndicator(
                  value: value,
                  strokeWidth: isMobile ? 6 : 8,
                  backgroundColor: Colors.transparent,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppThemeColor.appThemeColor,
                  ),
                  strokeCap: StrokeCap.round,
                );
              },
            ),
          ),
          // Percentage Text
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$percentage%',
                style: TextStyle(
                  fontSize: isMobile ? 16 : 18,
                  fontWeight: FontWeight.bold,
                  color: AppThemeColor.appTextColor,
                ),
              ),
              if (!isMobile) ...[
                const SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    color: AppThemeColor.appFadeTextColor,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class SkillItem {
  final int percentage;
  final String label;

  SkillItem({required this.percentage, required this.label});
}