
class Scheme {
  final String id;
  final String name;
  final String ministry;
  final String description;
  final List<String> benefits;
  final List<String> eligibility;
  final bool isEligible;
  final String iconColor;

  Scheme({
    required this.id,
    required this.name,
    required this.ministry,
    required this.description,
    required this.benefits,
    required this.eligibility,
    required this.isEligible,
    required this.iconColor,
  });
}
