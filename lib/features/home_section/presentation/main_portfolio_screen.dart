import 'package:akashmaroliportfolio/core/theme/app_theme_color.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 160),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi I am',
                  style: TextStyle(
                    fontSize: 24,
                    color: AppThemeColor.appTextColor,
                  ),
                ),
                Text(
                  'Akash Maroli',
                  style: TextStyle(
                    fontSize: 45,
                    fontWeight: FontWeight.bold,
                    color: AppThemeColor.appTextColor,
                  ),
                ),
                Text(
                  'Flutter Developer',
                  style: TextStyle(
                    fontSize: 70,
                    fontWeight: FontWeight.bold,
                    color: AppThemeColor.appThemeColor,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    websiteConnection(FontAwesomeIcons.instagram),
                    websiteConnection(FontAwesomeIcons.github),
                    websiteConnection(FontAwesomeIcons.linkedinIn),
                    websiteConnection(FontAwesomeIcons.whatsapp),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: Tooltip(
                        message: 'Hire me',
                        margin: EdgeInsets.only(top: 10),
                        child: ElevatedButton(
                          onPressed: () {
                            // CTA action
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppThemeColor.appThemeColor,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                            minimumSize: const Size(0, 55),
                          ),

                          child: const Text(
                            'Hire Me',
                            style: TextStyle(color: AppThemeColor.appTextColor),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: Tooltip(
                        message: 'Download CV',
                        margin: EdgeInsets.only(top: 10),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(
                              AppThemeColor.appThemeBackgroundColor,
                            ),
                            minimumSize: WidgetStateProperty.all(
                              const Size(0, 56),
                            ),
                            side: WidgetStateProperty.resolveWith<BorderSide>(
                              (states) {
                                if (states.contains(WidgetState.hovered)) {
                                  return BorderSide(
                                    color:
                                        AppThemeColor
                                            .appThemeColor, // 👈 hover color
                                    width: .5,
                                  );
                                }
                                return BorderSide(
                                  color:
                                      AppThemeColor
                                          .appTextColor, // 👈 normal color
                                  width: 0.5,
                                );
                              },
                            ),
                          ),
                          child: const Text(
                            'Download CV',
                            style: TextStyle(color: AppThemeColor.appTextColor),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: Column(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage('assets/profile_image.png'),
                radius: 200,
              ),
            ],
          ),
        ),
      ],
    );
  }

  websiteConnection(IconData icon) {
    return IconButton(onPressed: () {}, icon: FaIcon(icon));
  }
}
