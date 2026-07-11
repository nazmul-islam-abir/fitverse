# 🛡️ MUSCLE POWER - The Ultimate Fitness Ecosystem

![Muscle Power Splash](https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1200)

**Muscle Power** is a high-performance, all-in-one fitness application designed for elite athletes and serious gym-goers. It combines advanced biometric tracking, social community engagement, AI-powered nutrition, and a first-of-its-kind "Connected Gym Portal" for physical training centers.

---

## 🚀 Key Features

### 1. 🧬 Bio-Hacking & Progress Tracking
*   **Daily Analysis**: Deep-dive metrics including real-time heart rate (BPM) and muscle group intensity heatmaps.
*   **Body Evolution**: Log weight, body fat %, muscle mass, and measurements (waist, chest, arms) with interactive line charts.
*   **Equipment Utilization**: Track exactly how much time you spend on specific machines (Power Rack, Cable Column, etc.).

### 2. 🤖 AI Calorie Scanner
*   **Computer Vision Nutrition**: Take a photo of your meal to get an instant breakdown of calories, protein, carbs, and fats.
*   **AI Nutritionist Note**: Receive professional dietitian advice based on your food choices.
*   **Manual Refinement**: Effortlessly adjust portions and add side dishes with one-tap shortcuts.

### 3. 🏟️ Connected Gym Portal (B2B)
A dedicated "App-within-an-App" for physical gym members (e.g., *Titans Forge*):
*   **Private Dashboard**: Membership status, days remaining, and direct trainer announcements.
*   **Curated Workout Plans**: 4-week structured programs provided directly by your gym owner.
*   **Gym Nutrition**: Custom meal schedules and alternative food options for every meal period.
*   **Attendance Tracker**: Monthly heatmap and training streak monitoring.

### 4. ⚔️ Daily Missions (PUBG-Style Leveling)
*   **Soldier Rank System**: Complete unique daily tasks (e.g., "50 Explosive Pushups") to earn XP.
*   **Level Up**: Increase your global status and unlock new "Achievements."
*   **Visual Gratification**: Collect badges and medals for consistency and performance milestones.

### 5. 🛒 Honest Marketplace
*   **Scientific Supplement Lab**: Scan supplement bottles to check their "Science Score" based on clinical data and optimize your daily stack timing.
*   **Grocery Battle Plan**: Dynamically generated shopping lists sorted by grocery aisle with estimated costs.
*   **Social Commerce Feed**: Buy elite gear and supplements directly from verified brands in a beautiful social-style feed.

### 6. 🤝 Community & Elite Trainers
*   **Trainer Social Hub**: Follow, like, and comment on blogs and activity posts from world-class coaches.
*   **Professional Hiring**: Instantly connect and hire verified trainers to manage your fitness journey.

---

## 🛠 Tech Stack

*   **Framework**: [Flutter](https://flutter.dev/) (Material 3)
*   **Backend**: [Supabase](https://supabase.com/) (Authentication, PostgreSQL, Real-time Database, Storage)
*   **Architecture**: **MVVM** (Model-View-ViewModel) for clean separation of concerns.
*   **State Management**: [Provider](https://pub.dev/packages/provider)
*   **Data Visualization**: [fl_chart](https://pub.dev/packages/fl_chart)
*   **Video Playback**: [Chewie](https://pub.dev/packages/chewie) & [Video Player](https://pub.dev/packages/video_player)
*   **Design**: Modern Dark Theme with **Glassmorphism** UI components and High-Intensity Crimson accents.

---

## 🏗 Project Structure

The project follows a **Feature-First Architecture** to ensure scalability:

```text
lib/
├── core/               # Shared themes, constants, and utilities
├── features/           # Main consumer features
│   ├── auth/           # Login & Signup
│   ├── calorie_tracker/# AI Scanner logic
│   ├── dashboard/      # Home, Events, News
│   ├── marketplace/    # Honest Market & Supplement Lab
│   ├── profile/        # User hub & Drawer
│   ├── ranking/        # Global leaderboard
│   └── workouts/       # Video training library
├── gym_portal/         # Specialized B2B Modules
│   ├── connected_gym/  # Member-only dashboard & plans
│   └── trainers/       # Social feed & hiring
└── shared/             # Reusable UI components
```

---

## 🔮 Coming Soon (Roadmap)

- [ ] **AI Form Correction**: Real-time rep counting and posture correction via front camera.
- [ ] **Wearable Sync**: Native integration with Apple Watch, Garmin, and Whoop.
- [ ] **Squad Battles**: Form squads with friends and compete in weekly "War Zone" challenges.
- [ ] **Gym Machine IQ**: Scan QR codes on gym machines to instantly log weights and see your PR history.

---

## 🏁 Getting Started

1.  **Clone the Repo**:
    ```bash
    git clone https://github.com/nazmul-islam-abir/fitverse
    ```
2.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Supabase Setup**:
    Initialize your Supabase project and add your `url` and `publishableKey` in `lib/main.dart`.
4.  **Run the App**:
    ```bash
    flutter run
    ```

---

### 🛡️ Unleash Your Inner Beast.
*Built for those who live for the grind.*

## Created By

*   **All credit reserved to the original author**: [Md. Nazmul Islam Abir](https://github.com/nazmul-islam-abir)