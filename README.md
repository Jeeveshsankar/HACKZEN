# 🌌 HACKZEN

[![License: MIT](https://img.shields.io/badge/License-MIT-purple.svg)](https://opensource.org/licenses/MIT)
[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?logo=flutter&logoColor=white)](https://flutter.dev)
[![State: Riverpod](https://img.shields.io/badge/State-Riverpod-blue?logo=dart)](https://riverpod.dev)

> **Where Ideas Become Startups.** The next-generation hackathon platform designed for the decentralized era of innovation.

![HACKZEN Hero Banner](assets/images/banner.png)

---

## ⚡ The Vision

**HACKZEN** isn't just another hackathon app; it's a high-performance **innovation node**. Built with a focus on speed, aesthetics, and seamless collaboration, it provides a state-of-the-art environment for developers, designers, and visionaries to transform raw ideas into scalable startups.

## 🚀 Key Features

### 🛠️ Interactive Portals
Tailored experiences for every role in the ecosystem:
- **Participant Portal:** Real-time dashboards, team huddles, and milestone tracking.
- **Organizer Portal:** Centralized management of challenges, prize pools, and global alerts.
- **Judge Portal:** Secure scoring matrix with innovation and technical weightage.
- **Mentor & Investor Portals:** Direct pipelines for feedback and seed-round scouting.

### 🧩 Glass-morphic UI
A premium, futuristic interface using a custom-built **Glass Design System**:
- Parallax-driven cards with real-time gyroscope responsiveness.
- Smooth, micro-animation-led transitions for a seamless UX.
- Dynamic theme adaptation based on event status.

### 🛡️ Secure Identity (HackPassport)
Manage your developer reputation with a decentralized identifier:
- Verified badges and win-streak analytics.
- Integrated XP system to track global builder rankings.
- Secure, encrypted user metadata.

### 📡 Global Synchronization
- **Real-time Chat:** Encrypted channels for team collaboration.
- **Backend Service:** Mock backend using a reactive Stream-based architecture, ready for Firebase/Supabase integration.
- **Live Updates:** Constant state heartbeat for track progress and live leaderboards.

---

## 🛠️ Tech Stack

- **Framework:** [Flutter](https://flutter.dev) (Latest Stable)
- **State Management:** [Riverpod](https://riverpod.dev)
- **Navigation:** [GoRouter](https://pub.dev/packages/go_router)
- **Animations:** [Flutter Animate](https://pub.dev/packages/flutter_animate) & Custom Tween Sequences
- **Icons:** [Material Design Symbols](https://fonts.google.com/icons)

---

## 🛫 Getting Started

### Prerequisites

- Flutter SDK (>= 3.0.0)
- Dart SDK (>= 3.0.0)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/hackzen.git
   cd hackzen
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the application:**
   ```bash
   flutter run
   ```

---

## 📂 Project Structure

```text
lib/
├── app/               # Core application configuration (Router, Theme)
├── core/              # Shared logic, services, and base models
│   ├── models/        # Data contracts
│   ├── services/      # Backend & Logic drivers
│   └── widgets/       # Reusable GlassDesign components
└── features/          # Domain-specific modules
    ├── auth/          # Authentication flows
    ├── participant/   # Participant-specific features
    ├── splash/        # Animated entry experience
    └── ...            # Other portal implementations
```

---

## 🛣️ Roadmap

- [ ] **Phase 1:** Complete UI Implementation of all Portals (In Progress)
- [ ] **Phase 2:** Firebase Authentication & Cloud Firestore Integration
- [ ] **Phase 3:** Real-time Video Huddles via Agora/Jitsi
- [ ] **Phase 4:** AI-driven Team Matching Algorithm
- [ ] **Phase 5:** Global Node Deployment & Mobile APK Release

---

## 🤝 Contributing

We welcome explorers and builders! To contribute:

1. **Fork** the project.
2. **Create** your feature branch (`git checkout -b feature/AmazingFeature`).
3. **Commit** your changes (`git commit -m 'Add AmazingFeature'`).
4. **Push** to the branch (`git push origin feature/AmazingFeature`).
5. **Open** a Pull Request.

---

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

<p align="center">
  Built with 💜 for the next generation of builders.
</p>
