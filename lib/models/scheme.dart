class Scheme {
  final String? schemeId;
  final String name;
  final String? schemeLevel;
  final String description;
  final String? benefits;
  final String? tags;
  final String? schemeLink;
  final int? score;
  final String? iconColor;

  Scheme({
    this.schemeId,
    required this.name,
    this.schemeLevel,
    required this.description,
    this.benefits,
    this.tags,
    this.schemeLink,
    this.score,
    this.iconColor,
  });

  factory Scheme.fromJson(Map<String, dynamic> json) {
    return Scheme(
      schemeId: json['scheme_id'],
      name: json['scheme_name'] ?? '',           // n8n uses scheme_name
      schemeLevel: json['scheme_level'],
      description: json['description'] ?? '',
      benefits: json['benefits'],
      tags: json['tags'],
      schemeLink: json['application_link'],      // n8n uses application_link
      score: json['score'],
      iconColor: _getIconColor(json['tags']),
    );
  }

  static String? _getIconColor(String? tags) {
    if (tags == null) return 'blue';
    if (tags.contains('health')) return 'green';
    if (tags.contains('insurance')) return 'orange';
    if (tags.contains('pension')) return 'purple';
    if (tags.contains('housing')) return 'teal';
    return 'blue';
  }
}
