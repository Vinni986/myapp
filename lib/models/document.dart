
class Document {
  final String id;
  final String type;
  final String status; // verified, pending, not_uploaded
  final String? documentNumber;
  final String? name;
  final String? filePath;
  final DateTime? uploadedAt;

  Document({
    required this.id,
    required this.type,
    required this.status,
    this.documentNumber,
    this.name,
    this.filePath,
    this.uploadedAt,
  });
}
