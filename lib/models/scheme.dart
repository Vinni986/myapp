// lib/models/scheme.dart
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
      name: json['scheme_name'] ?? json['name'] ?? '',
      schemeLevel: json['scheme_level'],
      description: json['description'] ?? '',
      benefits: json['benefits'],
      tags: json['tags'],
      schemeLink: json['application_link'] ?? json['schemeLink'],
      score: json['score'],
      iconColor: _getIconColor(json['tags']),
    );
  }

  // Parse benefits string into list
  List<String> get benefitsList {
    if (benefits == null || benefits!.isEmpty) return [];
    return benefits!.split(',').map((b) => b.trim()).toList();
  }

  // Parse tags string into list
  List<String> get tagsList {
    if (tags == null || tags!.isEmpty) return [];
    return tags!.split(',').map((t) => t.trim()).toList();
  }

  // Get scheme level display text
  String get schemeLevelDisplay {
    switch (schemeLevel) {
      case 'central':
        return '🇮🇳 Central Government';
      case 'state':
        return '🏛️ State Government';
      default:
        return schemeLevel ?? 'Government';
    }
  }

  static String? _getIconColor(String? tags) {
    if (tags == null) return 'blue';
    if (tags.contains('health')) return 'green';
    if (tags.contains('insurance')) return 'orange';
    if (tags.contains('pension')) return 'purple';
    if (tags.contains('housing')) return 'teal';
    if (tags.contains('food')) return 'orange';
    return 'blue';
  }
}
