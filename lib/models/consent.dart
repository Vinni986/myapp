
import 'package:flutter/material.dart';

class Consent {
  String id;
  String title;
  String description;
  bool isGranted;
  DateTime updatedAt;

  Consent({
    required this.id,
    required this.title,
    required this.description,
    required this.isGranted,
    required this.updatedAt,
  });
}
