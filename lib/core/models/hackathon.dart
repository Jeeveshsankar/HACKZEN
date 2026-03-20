import 'package:flutter/material.dart';

class Hackathon {
  final String id;
  final String title;
  final String organizer;
  final String description;
  final String prizePool;
  final DateTime startDate;
  final DateTime endDate;
  final String status;
  final double progress;
  final List<String> tags;
  final Color accentColor;
  final bool isApplied;

  Hackathon({
    required this.id,
    required this.title,
    required this.organizer,
    required this.description,
    required this.prizePool,
    required this.startDate,
    required this.endDate,
    required this.status,
    this.progress = 0.0,
    required this.tags,
    required this.accentColor,
    this.isApplied = false,
  });

  Hackathon copyWith({
    String? id,
    String? title,
    String? organizer,
    String? description,
    String? prizePool,
    DateTime? startDate,
    DateTime? endDate,
    String? status,
    double? progress,
    List<String>? tags,
    Color? accentColor,
    bool? isApplied,
  }) {
    return Hackathon(
      id: id ?? this.id,
      title: title ?? this.title,
      organizer: organizer ?? this.organizer,
      description: description ?? this.description,
      prizePool: prizePool ?? this.prizePool,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      tags: tags ?? this.tags,
      accentColor: accentColor ?? this.accentColor,
      isApplied: isApplied ?? this.isApplied,
    );
  }
}
