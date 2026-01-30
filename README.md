# 🩺 DiabetesAI Pro

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white)
![Scikit-Learn](https://img.shields.io/badge/Scikit--Learn-F7931E?style=for-the-badge&logo=scikit-learn&logoColor=white)

**An AI-powered diabetes risk assessment application built with Flutter and Machine Learning**

</div>

---

## 📖 Overview

DiabetesAI Pro is a professional-grade mobile application that leverages machine learning algorithms to assess diabetes risk based on clinical parameters. The app provides an intuitive interface for users to input their health metrics and receive instant AI-powered risk predictions.

### ✨ Key Features

- 🤖 **AI-Powered Predictions** - Uses Random Forest ML model trained on clinical data
- 📱 **Cross-Platform** - Built with Flutter for Android, iOS, Web, and Desktop
- 🎨 **Premium UI/UX** - Stunning glassmorphism design with animated backgrounds
- 👥 **Gender-Specific** - Tailored input fields based on gender selection
- 📊 **Detailed Results** - Comprehensive risk analysis with visualization
- 🔒 **Privacy-Focused** - No data stored; all processing is done server-side

---

## 📸 Screenshots

| Splash Screen | Home | Prediction | Results |
|:---:|:---:|:---:|:---:|
| Animated logo | Premium dashboard | Clinical input form | Risk analysis |

---

## 🛠️ Technology Stack

### Frontend
- **Flutter** - Cross-platform UI framework
- **Dart** - Programming language
- **Material Design 3** - Modern UI components

### Backend
- **FastAPI** - Python web framework
- **Scikit-Learn** - Machine learning library
- **Random Forest** - Classification algorithm
- **Hugging Face Spaces** - Model hosting

---

## 🏗️ Project Structure

```
diabetes_app/
├── lib/
│   ├── main.dart                    # App entry point
│   ├── screens/
│   │   ├── splash_screen.dart       # Animated splash screen
│   │   ├── home_screen.dart         # Main dashboard
│   │   ├── prediction_screen.dart   # Clinical input form
│   │   ├── result_screen.dart       # Risk analysis display
│   │   └── about_screen.dart        # Developer & app info
│   ├── services/
│   │   └── api_service.dart         # API communication
│   └── widgets/
│       └── premium_widgets.dart     # Custom UI components
├── android/                         # Android-specific files
├── ios/                             # iOS-specific files
├── web/                             # Web-specific files
├── pubspec.yaml                     # Dependencies
└── README.md                        # This file
```

---

## 📋 Input Parameters

The app collects the following clinical parameters for prediction:

| Parameter | Description | Unit | Range |
|-----------|-------------|------|-------|
| **Pregnancies** | Number of pregnancies (women only) | count | 0-17 |
| **Glucose** | Plasma glucose concentration | mg/dL | 0-200 |
| **Blood Pressure** | Diastolic blood pressure | mm Hg | 0-122 |
| **Skin Thickness** | Triceps skinfold thickness | mm | 0-99 |
| **Insulin** | 2-Hour serum insulin | μU/mL | 0-846 |
| **BMI** | Body mass index | kg/m² | 0-67 |
| **Pedigree** | Diabetes pedigree function | - | 0.0-2.5 |
| **Age** | Patient age | years | 21-81 |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code
- A device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/khabmk9/DiabetesAI-Pro.git
   cd diabetes_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Build for Production

**Android APK:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

---

## 🌐 API Endpoint

The app communicates with a FastAPI backend hosted on Hugging Face Spaces:

```
POST https://mk6783336-ml.hf.space/predict
```

**Request Body:**
```json
{
  "pregnancies": 0,
  "glucose": 120.0,
  "blood_pressure": 80.0,
  "skin_thickness": 20.0,
  "insulin": 80.0,
  "bmi": 25.5,
  "pedigree": 0.5,
  "age": 30
}
```

**Response:**
```json
{
  "prediction": 0,
  "probability": 0.23,
  "risk_level": "Low Risk"
}
```

---

## 🎨 Design System

### Color Palette

| Color | Hex | Usage |
|-------|-----|-------|
| 🟢 Cyan Accent | `#00F5D4` | Primary actions, highlights |
| 🟣 Purple | `#7B2FFF` | Secondary accents |
| 🔴 Pink | `#FF6B9D` | Warnings, female indicators |
| 🟡 Yellow | `#FFD93D` | Alerts, notifications |
| ⚫ Dark Background | `#0A0A1A` | Main background |

### Features

- **Animated Blob Backgrounds** - Smooth morphing gradient blobs
- **Glassmorphism Cards** - Frosted glass effect containers
- **Gradient Text** - Shader-masked gradient typography
- **Micro-Animations** - Smooth transitions and feedback

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## ⚠️ Medical Disclaimer

> **Important:** This application is for **educational and screening purposes only**. It is not intended to replace professional medical advice, diagnosis, or treatment. Always consult with qualified healthcare professionals for medical decisions.

---

## 👨‍💻 Developer

<div align="center">

**Mujahid**  
*BS Bioinformatics*  
*Hazara University, Pakistan*

</div>

---

## 📄 License

© 2025 Mujahid. All Rights Reserved.

---

<div align="center">

**Made with ❤️ and Flutter**

</div>
