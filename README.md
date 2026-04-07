<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-brightgreen?style=for-the-badge" />
  <img src="https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge" />
</p>

<h1 align="center">🩺 RenalCheck PH</h1>

<p align="center">
  <strong>A kidney health risk assessment tool designed for young Filipino adults.</strong>
</p>

<p align="center">
  <em>"Your Kidney Health, Our Priority" — Gawa para sa Pilipino 🇵🇭</em>
</p>

---

## 📋 About

**RenalCheck PH** is a mobile application that helps young Filipino adults (ages 18–35) assess their risk for chronic kidney disease (CKD). The app delivers a guided, multi-step health questionnaire that evaluates demographic, lifestyle, family history, medical history, environmental, and awareness factors to generate a personalized kidney risk profile.

Built with a "Calm Confidence" design philosophy — the interface is warm, non-clinical, and culturally tailored with Filipino language support (English, Tagalog, Bisaya).

---

## ✨ Features

| Feature | Description |
|---|---|
| 🏠 **Dashboard** | At-a-glance risk profile with an animated semicircular gauge and status summary |
| 📝 **6-Step Assessment** | Guided questionnaire covering demographics, lifestyle, family & medical history, awareness, and environmental factors |
| 📊 **Risk Results** | Color-coded risk breakdown (Low / Moderate / High) with actionable health recommendations |
| 📚 **Health Library** | Curated kidney health resources and research citations |
| 👤 **User Profile** | Personal health summary and assessment history |
| 🌐 **Trilingual Support** | Language toggle for English (EN), Tagalog (TL), and Bisaya (BS) |
| 🎨 **Filipino-First Design** | Culturally relevant UI with local health benchmarks and Tagalog/Bisaya translations |

---

## 🏗️ Architecture

```
lib/
├── main.dart                          # App entry point & route configuration
├── theme/
│   └── app_theme.dart                 # Design system tokens (colors, typography)
├── models/
│   └── assessment_data.dart           # Assessment state & risk calculation logic
├── widgets/
│   ├── bottom_nav_bar.dart            # Bottom navigation shell
│   ├── language_selector.dart         # EN/TL/BS language toggle pill
│   ├── risk_gauge.dart                # Animated semicircular risk gauge
│   ├── likert_scale.dart              # Likert & frequency scale inputs
│   └── question_card.dart             # Reusable assessment question card
└── screens/
    ├── welcome_screen.dart            # Splash / authentication entry
    ├── home_screen.dart               # Dashboard with risk gauge & categories
    ├── assessment_hub_screen.dart      # Assessment history & citations
    ├── results_screen.dart            # Risk results & recommendations
    ├── profile_screen.dart            # User profile
    ├── health_library_screen.dart     # Health resources
    └── assessment/
        ├── demographic_screen.dart    # Step 1: Age, gender, civil status
        ├── lifestyle_factors_screen.dart   # Step 2: Diet & habits
        ├── lifestyle_factors_2_screen.dart # Step 3: Activity & sleep
        ├── family_history_screen.dart      # Step 4: Family health history
        ├── medical_history_screen.dart     # Step 5: Personal medical history
        ├── awareness_screen.dart           # Step 6: Health awareness
        └── environmental_screen.dart       # Step 7: Environmental exposure
```

---

## 🎨 Design System

The app uses a custom design system inspired by calm, trustworthy healthcare aesthetics:

| Token | Value |
|---|---|
| **Primary** | `#006271` (Deep Teal) |
| **Secondary** | `#00838F` |
| **Accent** | `#4DB6AC` |
| **Heading Font** | Poppins (Bold) |
| **Body Font** | Nunito (Regular) |
| **Corner Radius** | 16–24px (cards), 9999px (buttons) |
| **Surface Style** | Glassmorphism with subtle shadows |

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x or later)
- Chrome (for web) or Android/iOS emulator

### Installation

```bash
# Clone the repository
git clone https://github.com/username-karl/RenalCheck.git
cd RenalCheck

# Install dependencies
flutter pub get

# Run on Chrome (web)
flutter run -d chrome

# Run on Android emulator
flutter run -d android

# Run on iOS simulator
flutter run -d ios
```

---

## 📱 Screens

### Welcome Screen
> Teal gradient splash with trilingual language toggle, guest access, and login/signup options.

### Home Dashboard
> Risk gauge visualization, status summary, category grid for quick navigation, and the "Alagang Pinoy" trust banner.

### Assessment Flow (6 Steps)
> Linear, guided questionnaire with progress tracking, culturally adapted questions, and Filipino translations.

### Results
> Risk breakdown by category with color-coded indicators and personalized health recommendations.

---

## 🧪 Risk Calculation

The assessment evaluates responses across multiple domains and computes a weighted risk score:

| Domain | Weight | Description |
|---|---|---|
| Lifestyle | High | Diet, physical activity, sleep, substance use |
| Family History | Medium | Hereditary kidney/cardiovascular conditions |
| Medical History | High | Existing conditions (diabetes, hypertension) |
| Awareness | Low | Health literacy and preventive behavior |
| Environmental | Medium | Pollution, water quality, occupational exposure |

**Risk Levels:**
- 🟢 **Low Risk** (0–3.3): Healthy indicators, continue preventive care
- 🟡 **Moderate Risk** (3.4–6.6): Some risk factors present, lifestyle changes recommended
- 🔴 **High Risk** (6.7–10): Significant risk factors, medical consultation advised

---

## 🛠️ Tech Stack

- **Framework:** Flutter 3.x
- **Language:** Dart
- **Typography:** Google Fonts (Poppins, Nunito)
- **State Management:** Local state (StatefulWidget)
- **Target Platforms:** Android, iOS, Web

---

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

<p align="center">
  Made with ❤️ for Filipino kidney health awareness
</p>
