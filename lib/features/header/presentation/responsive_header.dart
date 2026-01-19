import 'package:akashmaroliportfolio/features/header/presentation/desktop_header.dart';
import 'package:akashmaroliportfolio/features/header/presentation/mobile_header.dart';
import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ResponsiveHeader extends StatelessWidget
    implements PreferredSizeWidget {
  const ResponsiveHeader({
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
  final GlobalKey aboutKey;
  final GlobalKey serviceKey;
  final GlobalKey projectsKey;
  final GlobalKey contactKey;

  @override
  Widget build(BuildContext context) {
    final breakpoints = ResponsiveBreakpoints.of(context);

    return breakpoints.isDesktop
        ? DesktopHeader(
            onNavigate: onNavigate,
            homeKey: homeKey,
            aboutKey: aboutKey,
            serviceKey: serviceKey,
            projectsKey: projectsKey,
            contactKey: contactKey,
          )
        : MobileHeader(
            onNavigate: onNavigate,
            homeKey: homeKey,
            aboutKey: aboutKey,
            projectsKey: projectsKey,
            contactKey: contactKey,
          );
  }

  @override
  Size get preferredSize => const Size.fromHeight(64);
}
