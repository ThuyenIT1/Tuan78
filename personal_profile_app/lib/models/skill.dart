class Skill {
  final String name;
  final double level; // 0.0 to 1.0
  final String? icon;

  Skill({
    required this.name,
    required this.level,
    this.icon,
  });

  // Sample skills data
  static List<Skill> getSampleSkills() {
    return [
      Skill(name: 'Flutter', level: 0.9),
      Skill(name: 'Dart', level: 0.85),
      Skill(name: 'Firebase', level: 0.75),
      Skill(name: 'REST API', level: 0.8),
      Skill(name: 'UI/UX Design', level: 0.7),
      Skill(name: 'Git & GitHub', level: 0.85),
      Skill(name: 'State Management', level: 0.8),
      Skill(name: 'Responsive Design', level: 0.9),
    ];
  }
}
