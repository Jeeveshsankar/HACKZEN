import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/hackathon.dart';
import '../models/project.dart';
import '../models/user_model.dart';
import '../services/backend_service.dart';

final hackathonsProvider = StreamProvider<List<Hackathon>>((ref) async* {
  backendService.init();
  yield backendService.currentHackathons;
  yield* backendService.hackathonsStream;
});

final projectsStreamProvider = StreamProvider<List<Project>>((ref) async* {
  yield backendService.currentProjects;
  yield* backendService.projectsStream;
});

final talentsStreamProvider = StreamProvider<List<TalentNode>>((ref) async* {
  yield backendService.currentTalents;
  yield* backendService.talentsStream;
});

final globalAlertsProvider = StreamProvider<String?>((ref) {
  return backendService.globalAlertsStream;
});

final activeHackathonProvider = Provider<AsyncValue<Hackathon?>>((ref) {
  final hackathons = ref.watch(hackathonsProvider);
  return hackathons.whenData(
    (list) => list.firstWhere((h) => h.status == "LIVE"),
  );
});

final upcomingHackathonsProvider = Provider<AsyncValue<List<Hackathon>>>((ref) {
  final hackathons = ref.watch(hackathonsProvider);
  return hackathons.whenData(
    (list) => list.where((h) => h.status == "UPCOMING").toList(),
  );
});
