import 'package:akashmaroliportfolio/core/config/env.dart';
import 'package:akashmaroliportfolio/core/utils/url_launcher.dart';
import 'package:flutter/material.dart';

class ProjectSection extends StatelessWidget {
  const ProjectSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.black,
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width > 900 ? 80 : 20,
        vertical: 80,
      ),
      child: Column(
        children: [
          // Header
          Text(
            'Featured Projects',
            style: TextStyle(
              color: Colors.deepOrange,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Real World Applications',
            style: TextStyle(
              color: Colors.white,
              fontSize: MediaQuery.of(context).size.width > 600 ? 48 : 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 60),

          // Project 1 - MedValley
          _buildProjectCard(
            context,
            isReversed: false,
            title: 'MedValley',
            description:
                'A mini hospital management system with Patient, Doctor, and Admin modules. '
                'Implemented secure authentication and role-based access control using Firebase Authentication. '
                'Integrated Supabase for real-time database operations and secure file uploads. '
                'Handled appointment booking, real-time updates, and error recovery while following clean architecture. '
                'Used Bloc, GetX, and Riverpod for scalable and maintainable state management.',
            imageWidget: _buildProjectImage1(),
            urlGit: AppEnv.medvalleyGitUrl,urlApp: AppEnv.medvalleyAppUrl
          ),

          const SizedBox(height: 100),

          // Project 2 - Destinoz
          _buildProjectCard(
            context,
            isReversed: true,
            title: 'Destinoz',
            description:
                'An offline-first travel companion application that helps users manage must-visit places, '
                'travel budgets, and personal travel journals. '
                'Built using Hive local database for fast and efficient offline data storage and retrieval. '
                'Focused on clean UI, smooth UX, and reliable performance without internet dependency.',
            imageWidget: _buildProjectImage2(),
            urlGit:AppEnv.destinozGitUrl ,urlApp:AppEnv.destinozAppUrl ,
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(
    BuildContext context, {
    required bool isReversed,
    required String title,
    required String description,
    required Widget imageWidget,
    required String urlGit,
    required String urlApp,
  }) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    final contentWidget = Container(
      constraints: const BoxConstraints(maxWidth: 500),
      child: Column(
        crossAxisAlignment: isReversed && isDesktop
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(
            'Featured Project',
            style: TextStyle(
              color: Colors.deepOrange,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            description,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 16,
              height: 1.6,
            ),
            textAlign:
                isReversed && isDesktop ? TextAlign.right : TextAlign.left,
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: isReversed && isDesktop
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            children: [
              _buildIconButton(Icons.code,urlGit),
              const SizedBox(width: 16),
              _buildIconButton(Icons.open_in_new,urlApp),
            ],
          ),
        ],
      ),
    );

    if (!isDesktop) {
      return Column(
        children: [
          imageWidget,
          const SizedBox(height: 32),
          contentWidget,
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: isReversed
          ? [
              Expanded(child: contentWidget),
              const SizedBox(width: 60),
              Expanded(child: imageWidget),
            ]
          : [
              Expanded(child: imageWidget),
              const SizedBox(width: 60),
              Expanded(child: contentWidget),
            ],
    );
  }

  // ---------------- PROJECT IMAGES ----------------

  Widget _buildProjectImage1() {
    return _imageWrapper(
      child: Icon(Icons.local_hospital,
          size: 80, color: Colors.deepOrange),
    );
  }

  Widget _buildProjectImage2() {
    return _imageWrapper(
      child: Icon(Icons.travel_explore,
          size: 80, color: Colors.deepOrange),
    );
  }

  Widget _imageWrapper({required Widget child}) {
    return Container(
      height: 400,
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: Center(
        child: Container(
          width: 260,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Center(child: child),
        ),
      ),
    );
  }

Widget _buildIconButton(IconData icon, String url) {
  final isHovered = ValueNotifier(false);

  return MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => isHovered.value = true,
    onExit: (_) => isHovered.value = false,
    child: GestureDetector(
      onTap: () => launchExternalUrl(url),
      child: ValueListenableBuilder<bool>(
        valueListenable: isHovered,
        builder: (context, hovered, _) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: hovered ? Colors.deepOrange : Colors.transparent,
              border: Border.all(color: Colors.deepOrange, width: 2),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Icon(
              icon,
              size: 20,
              color: hovered ? Colors.black : Colors.deepOrange,
            ),
          );
        },
      ),
    ),
  );
}

}
