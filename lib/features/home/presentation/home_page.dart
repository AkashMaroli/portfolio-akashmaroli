import 'package:akashmaroliportfolio/core/theme/app_theme_color.dart';
import 'package:akashmaroliportfolio/features/about/presentation/about_section.dart';
import 'package:akashmaroliportfolio/features/contact/presentation/contact_section.dart';
import 'package:akashmaroliportfolio/features/header/presentation/responsive_header.dart';
import 'package:akashmaroliportfolio/features/home_section/presentation/main_portfolio_screen.dart';
import 'package:akashmaroliportfolio/features/projects/presentation/projects_section.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final homeKey = GlobalKey();
  final aboutKey = GlobalKey();
  final projectsKey = GlobalKey();
  final contactKey = GlobalKey();

  void scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }
  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppThemeColor.appThemeBackgroundColor,
    appBar: ResponsiveHeader(
      onNavigate: scrollTo,
      homeKey: homeKey,
      aboutKey: aboutKey,
      projectsKey: projectsKey,
      contactKey: contactKey,
    ),
    body: SingleChildScrollView(
      child: Column(
        children: [
          Container(key: homeKey, child: HomeSection()),
          Container(key: aboutKey, child: AboutSection()),
          Container(key: projectsKey, child: ProjectsSection()),
          Container(key: contactKey, child: ContactSection()),
        ],
      ),
    ),
  );
}

}
