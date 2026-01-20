
class Application {
  final String id;
  final String schemeId;
  final String schemeName;
  final String status;
  final DateTime appliedAt;
  final String applicationNumber;

  Application({
    required this.id,
    required this.schemeId,
    required this.schemeName,
    required this.status,
    required this.appliedAt,
    required this.applicationNumber,
  });
}
