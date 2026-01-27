import 'dart:html' as html;
import 'package:akashmaroliportfolio/core/config/env.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ResumeService {
  static final SupabaseClient _supabase =
      Supabase.instance.client;

 
  /// Tracks resume download and opens the resume
  static Future<void> downloadResume() async {
  try {
    await _supabase.from('resume_downloads').insert({});

    final anchor = html.AnchorElement(href: AppEnv.resumeUrl)
      ..setAttribute('download', 'Akash_MK_Resume.pdf')
      ..click();
  } catch (e) {
    debugPrint('Resume download failed: $e');
    html.window.open(AppEnv.resumeUrl, '_blank');
  }
}

}
