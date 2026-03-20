import 'package:flutter/material.dart';

enum NodeStatus { verified, pending, flagged }

class TalentNode {
  final String id;
  final String name;
  final String role;
  final List<String> skills;
  final Color color;
  final bool isOnline;
  final NodeStatus status;
  final String bio;
  final int wins;
  final String rep;
  bool isInvited;

  TalentNode({
    required this.id,
    required this.name,
    required this.role,
    required this.skills,
    required this.color,
    this.isOnline = false,
    this.status = NodeStatus.verified,
    this.bio = "",
    this.wins = 0,
    this.rep = "0",
    this.isInvited = false,
  });

  TalentNode copyWith({
    bool? isOnline,
    NodeStatus? status,
    bool? isInvited,
    String? name,
    String? bio,
  }) {
    return TalentNode(
      id: id,
      name: name ?? this.name,
      role: role,
      skills: skills,
      color: color,
      isOnline: isOnline ?? this.isOnline,
      status: status ?? this.status,
      bio: bio ?? this.bio,
      wins: wins,
      rep: rep,
      isInvited: isInvited ?? this.isInvited,
    );
  }
}
