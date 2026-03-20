import 'dart:async';
import '../models/hackathon.dart';
import '../models/project.dart';
import '../models/user_model.dart';
import '../../app/theme/colors.dart';

class BackendService {
  static final BackendService _instance = BackendService._internal();
  factory BackendService() => _instance;
  BackendService._internal();

  final _hackathonsController = StreamController<List<Hackathon>>.broadcast();
  final _projectsController = StreamController<List<Project>>.broadcast();
  final _talentsController = StreamController<List<TalentNode>>.broadcast();
  final _globalAlertsController = StreamController<String?>.broadcast();

  Stream<List<Hackathon>> get hackathonsStream => _hackathonsController.stream;
  Stream<List<Project>> get projectsStream => _projectsController.stream;
  Stream<List<TalentNode>> get talentsStream => _talentsController.stream;
  Stream<String?> get globalAlertsStream => _globalAlertsController.stream;

  final List<Hackathon> _currentHackathons = [
    Hackathon(
      id: "1",
      title: "Antigravity Dev-Fest 2026",
      organizer: "Google DeepMind",
      description:
          "Push the boundaries of agentic coding. Build autonomous AI agents that can solve real-world problems. Join a global community of innovators.",
      prizePool: r"$50,000",
      startDate: DateTime.now().subtract(const Duration(days: 1)),
      endDate: DateTime.now().add(const Duration(days: 2)),
      status: "LIVE",
      progress: 0.65,
      tags: ["AI", "Flutter", "Agentic"],
      accentColor: HackZenColors.violet,
      isApplied: true,
    ),
    Hackathon(
      id: "2",
      title: "Web3 Sustainability Hack",
      organizer: "Ethereum Foundation",
      description:
          "Build green dApps for a sustainable future. Focus on energy efficiency, carbon offsets, and renewable energy integration using blockchain.",
      prizePool: "5,00,000 INR",
      startDate: DateTime.now().add(const Duration(days: 5)),
      endDate: DateTime.now().add(const Duration(days: 10)),
      status: "UPCOMING",
      tags: ["Blockchain", "Ecotech"],
      accentColor: HackZenColors.cyan,
    ),
  ];

  final List<Project> _currentProjects = [
    Project(
      id: "p1",
      title: "EcoSphere AI",
      description:
          "Circular Economy Logistics optimization via neural networks.",
      hackathonId: "1",
      teamName: "Alpha Team",
      techStack: ["Python", "TensorFlow", "GCP"],
      innovationScore: 8.2,
      technicalScore: 7.5,
      submissionDate: DateTime.now(),
      accentColor: HackZenColors.investor,
    ),
    Project(
      id: "p2",
      title: "Quantum Ledger",
      description: "Layer 1 encryption for post-quantum security.",
      hackathonId: "1",
      teamName: "Cyber Knights",
      techStack: ["Rust", "WASM", "Solidity"],
      innovationScore: 9.0,
      technicalScore: 6.0,
      submissionDate: DateTime.now(),
      accentColor: HackZenColors.violet,
    ),
  ];

  final List<TalentNode> _currentTalents = [
    TalentNode(
      id: "u1",
      name: "Alex Rivera",
      role: "Full-Stack Dev",
      skills: ["TS", "Go", "GCP"],
      color: HackZenColors.violet,
      isOnline: true,
      bio: "Building the future of compute.",
      wins: 12,
      rep: "1.4k",
    ),
    TalentNode(
      id: "u2",
      name: "Sarah Chen",
      role: "Product Designer",
      skills: ["Figma", "UI", "UX"],
      color: HackZenColors.cyan,
      isOnline: true,
      bio: "Pixels with purpose.",
      wins: 8,
      rep: "900",
    ),
    TalentNode(
      id: "u3",
      name: "Mark Volt",
      role: "AI Engineer",
      skills: ["PyTorch", "NLP", "CUDA"],
      color: HackZenColors.amber,
      isOnline: false,
      bio: "LLM Fine-tuning specialist.",
      wins: 15,
      rep: "2.1k",
    ),
    TalentNode(
      id: "u4",
      name: "Elena Flux",
      role: "Blockchain lead",
      skills: ["Solidity", "Rust", "Zero Knowledge"],
      color: HackZenColors.smoke,
      isOnline: true,
      bio: "Securing the decentralized web.",
      wins: 20,
      rep: "3.5k",
    ),
  ];

  List<Hackathon> get currentHackathons => List.from(_currentHackathons);
  List<Project> get currentProjects => List.from(_currentProjects);
  List<TalentNode> get currentTalents => List.from(_currentTalents);

  bool _isInitialized = false;

  void init() {
    if (_isInitialized) return;
    _isInitialized = true;

    _hackathonsController.add(_currentHackathons);
    _projectsController.add(_currentProjects);
    _talentsController.add(_currentTalents);
    Timer.periodic(const Duration(seconds: 10), (_) {
      for (var i = 0; i < _currentHackathons.length; i++) {
        if (_currentHackathons[i].status == "LIVE" &&
            _currentHackathons[i].progress < 1.0) {
          _currentHackathons[i] = _currentHackathons[i].copyWith(
            progress: (_currentHackathons[i].progress + 0.002).clamp(0.0, 1.0),
          );
        }
      }
      _hackathonsController.add(_currentHackathons);
    });
  }

  void applyToHackathon(String id) {
    final index = _currentHackathons.indexWhere((h) => h.id == id);
    if (index != -1) {
      _currentHackathons[index] = _currentHackathons[index].copyWith(
        isApplied: true,
      );
      _hackathonsController.add(_currentHackathons);
    }
  }

  void submitProject(Project project) {
    _currentProjects.add(project);
    _projectsController.add(_currentProjects);
  }

  void scoreProject(String id, double innovation, double technical) {
    final index = _currentProjects.indexWhere((p) => p.id == id);
    if (index != -1) {
      _currentProjects[index] = _currentProjects[index].copyWith(
        innovationScore: innovation,
        technicalScore: technical,
        isJudged: true,
      );
      _projectsController.add(_currentProjects);
    }
  }

  void inviteTalent(String id) {
    final index = _currentTalents.indexWhere((t) => t.id == id);
    if (index != -1) {
      _currentTalents[index] = _currentTalents[index].copyWith(isInvited: true);
      _talentsController.add(_currentTalents);
    }
  }

  void broadcastAlert(String message) {
    _globalAlertsController.add(message);
    Future.delayed(
      const Duration(seconds: 5),
      () => _globalAlertsController.add(null),
    );
  }

  void verifyTalent(String id, NodeStatus status) {
    final index = _currentTalents.indexWhere((t) => t.id == id);
    if (index != -1) {
      _currentTalents[index] = _currentTalents[index].copyWith(status: status);
      _talentsController.add(_currentTalents);
    }
  }

  final String validPhone = "7397463420";
  bool verifyPhone(String phone) => phone == validPhone;

  void dispose() {
    _hackathonsController.close();
    _projectsController.close();
    _talentsController.close();
    _globalAlertsController.close();
  }
}

final backendService = BackendService();
