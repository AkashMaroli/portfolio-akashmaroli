import 'package:akashmaroliportfolio/core/theme/app_theme_color.dart';
import 'package:flutter/material.dart';

class MobileHeader extends StatelessWidget {
  const MobileHeader({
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
      title: const Text('.Dev',style: TextStyle(color: AppThemeColor.appThemeColor,),),
      backgroundColor: AppThemeColor.appThemeBackgroundColor,
      leading: IconButton(
        icon: const Icon(Icons.menu),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (_) => _MobileMenu(
              onNavigate: onNavigate,
              homeKey: homeKey,
              aboutKey: aboutKey,
              projectsKey: projectsKey,
              contactKey: contactKey,
            ),
          );
        },
      ),
    );
  }
}
class _MobileMenu extends StatelessWidget {
  const _MobileMenu({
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
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _item(context, 'Home', homeKey),
        _item(context, 'About', aboutKey),
        _item(context, 'Projects', projectsKey),
        _item(context, 'Contact', contactKey),
      ],
    );
  }

  Widget _item(BuildContext context, String label, GlobalKey key) {
    return ListTile(
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        onNavigate(key);
      },
    );
  }
}
