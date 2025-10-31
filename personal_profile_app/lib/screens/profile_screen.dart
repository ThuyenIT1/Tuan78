import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../models/skill.dart';
import '../models/social_link.dart';
import '../widgets/profile_header.dart';
import '../widgets/info_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/social_links_section.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final profile = UserProfile.getSampleProfile();
    final skills = Skill.getSampleSkills();
    final socialLinks = SocialLink.getSampleLinks();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
              ProfileHeader(profile: profile),
              
              const SizedBox(height: 8),
              
              // Personal Information
              InfoSection(profile: profile),
              
              // Skills Section
              SkillsSection(skills: skills),
              
              // Social Links
              SocialLinksSection(socialLinks: socialLinks),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
