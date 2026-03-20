import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/splash/splash_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/auth/auth_screen.dart';
import '../features/auth/role_selection_screen.dart';
import '../features/participant/participant_portal.dart';
import '../features/organizer/organizer_portal.dart';
import '../features/judge/judge_portal.dart';
import '../features/mentor/mentor_portal.dart';
import '../features/investor/investor_portal.dart';
import '../features/sponsor/sponsor_portal.dart';
import '../features/video/video_meeting_room.dart';
import '../features/chat/chat_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(path: '/auth', builder: (context, state) => const AuthScreen()),
      GoRoute(
        path: '/role-selection',
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      GoRoute(
        path: '/participant',
        builder: (context, state) => const ParticipantPortal(),
      ),
      GoRoute(
        path: '/organizer',
        builder: (context, state) => const OrganizerPortal(),
      ),
      GoRoute(path: '/judge', builder: (context, state) => const JudgePortal()),
      GoRoute(
        path: '/mentor',
        builder: (context, state) => const MentorPortal(),
      ),
      GoRoute(
        path: '/investor',
        builder: (context, state) => const InvestorPortal(),
      ),
      GoRoute(
        path: '/sponsor',
        builder: (context, state) => const SponsorPortal(),
      ),
      GoRoute(
        path: '/video-huddle/:name',
        builder:
            (context, state) => VideoMeetingRoom(
              teamName: state.pathParameters['name'] ?? 'Team Huddle',
            ),
      ),
      GoRoute(
        path: '/chat/:name',
        builder:
            (context, state) => ChatScreen(
              teamName: state.pathParameters['name'] ?? 'General Channel',
            ),
      ),
    ],
  );
});
