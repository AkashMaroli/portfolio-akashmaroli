import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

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
      color: const Color(0xFF0A0A0A),
      child: Column(
        children: [
          // Section Title
          Text(
            'Services',
            style: TextStyle(
              color: Colors.white,
              fontSize: isMobile ? 32 : 48,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          // Section Description
          Text(
            'I offer a wide range of services to help you build your dream digital product. From design\nto deployment, I\'ve got you covered.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: isMobile ? 14 : 16,
              height: 1.6,
            ),
          ),
          
          SizedBox(height: isMobile ? 40 : 60),
          
          // Services Grid
          _buildServicesGrid(isMobile),
        ],
      ),
    );
  }

  Widget _buildServicesGrid(bool isMobile) {
    final services = [
      ServiceItem(
        icon: Icons.phone_android,
        title: 'App Design',
        description: 'Creating intuitive and beautiful mobile application interfaces that prioritize user experience.',
      ),
      ServiceItem(
        icon: Icons.code,
        title: 'Flutter Dev',
        description: 'Building high-performance cross-platform mobile applications for iOS and Android.',
      ),
      ServiceItem(
        icon: Icons.language,
        title: 'Web Design',
        description: 'Responsive and modern web designs that look great on all devices and screen sizes.',
      ),
      ServiceItem(
        icon: Icons.dashboard_customize,
        title: 'UI/UX Design',
        description: 'Comprehensive user interface and user experience design systems for digital products.',
      ),
      ServiceItem(
        icon: Icons.storage,
        title: 'Backend',
        description: 'Robust backend integration using Firebase, Supabase, and RESTful APIs.',
      ),
      ServiceItem(
        icon: Icons.rocket_launch,
        title: 'Deployment',
        description: 'End-to-end app deployment and maintenance on Apkpure and Amazone App store.',
      ),
    ];

    if (isMobile) {
      return Column(
        children: services.map((service) => Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: _buildServiceCard(service,isMobile),
        )).toList(),
      );
    } else {
      return Wrap(
        spacing: 20,
        runSpacing: 20,
        alignment: WrapAlignment.center,
        children: services.map((service) => SizedBox(
          width: 350,
          child: _buildServiceCard(service,isMobile),
        )).toList(),
      );
    }
  }

  Widget _buildServiceCard(ServiceItem service,bool isMobile) {
    return Container(
      height: isMobile? 230: 260,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: const Color(0xFF151515),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: service.isHighlighted 
              ? const Color(0xFFFF6B35) 
              : Colors.transparent,
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: service.isHighlighted 
                  ? const Color(0xFFFF6B35) 
                  : const Color(0xFF1F1F1F),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              service.icon,
              color: service.isHighlighted 
                  ? Colors.white 
                  : const Color(0xFFFF6B35),
              size: 28,
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Title
          Text(
            service.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Description
          Text(
            service.description,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceItem {
  final IconData icon;
  final String title;
  final String description;
  final bool isHighlighted;

  ServiceItem({
    required this.icon,
    required this.title,
    required this.description,
    this.isHighlighted = false,
  });
}