import 'package:flutter/material.dart';

class Project {
  final String id;
  final String title;
  final String description;
  final String hackathonId;
  final String teamName;
  final List<String> techStack;
  final String? repoUrl;
  final String? demoUrl;
  double innovationScore;
  double technicalScore;
  bool isJudged;
  final DateTime submissionDate;
  final Color accentColor;

  Project({
    required this.id,
    required this.title,
    required this.description,
    required this.hackathonId,
    required this.teamName,
    required this.techStack,
    this.repoUrl,
    this.demoUrl,
    this.innovationScore = 0.0,
    this.technicalScore = 0.0,
    this.isJudged = false,
    required this.submissionDate,
    required this.accentColor,
  });

  Project copyWith({
    double? innovationScore,
    double? technicalScore,
    bool? isJudged,
  }) {
    return Project(
      id: id,
      title: title,
      description: description,
      hackathonId: hackathonId,
      teamName: teamName,
      techStack: techStack,
      repoUrl: repoUrl,
      demoUrl: demoUrl,
      innovationScore: innovationScore ?? this.innovationScore,
      technicalScore: technicalScore ?? this.technicalScore,
      isJudged: isJudged ?? this.isJudged,
      submissionDate: submissionDate,
      accentColor: accentColor,
    );
  }
}
