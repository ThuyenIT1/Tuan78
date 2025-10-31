import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/material.dart';

class SocialLink {
  final String name;
  final String url;
  final IconData icon;
  final Color color;

  SocialLink({
    required this.name,
    required this.url,
    required this.icon,
    required this.color,
  });

  // Sample social links
  static List<SocialLink> getSampleLinks() {
    return [
      SocialLink(
        name: 'GitHub',
        url: 'https://github.com/yourusername',
        icon: FontAwesomeIcons.github,
        color: const Color(0xFF181717),
      ),
      SocialLink(
        name: 'LinkedIn',
        url: 'https://linkedin.com/in/yourusername',
        icon: FontAwesomeIcons.linkedin,
        color: const Color(0xFF0A66C2),
      ),
      SocialLink(
        name: 'Twitter',
        url: 'https://twitter.com/yourusername',
        icon: FontAwesomeIcons.twitter,
        color: const Color(0xFF1DA1F2),
      ),
      SocialLink(
        name: 'Facebook',
        url: 'https://facebook.com/yourusername',
        icon: FontAwesomeIcons.facebook,
        color: const Color(0xFF1877F2),
      ),
      SocialLink(
        name: 'Instagram',
        url: 'https://instagram.com/yourusername',
        icon: FontAwesomeIcons.instagram,
        color: const Color(0xFFE4405F),
      ),
    ];
  }
}
