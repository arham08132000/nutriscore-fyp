# NutriScore - AI-Powered Food Nutrition Tracking System

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Python 3.10+](https://img.shields.io/badge/python-3.10+-blue.svg)](https://www.python.org/downloads/)
[![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev)

## 📋 Project Overview

NutriScore is a sophisticated Final Year Project (FYP) that introduces an AI-powered system designed to facilitate informed dietary decisions through food recognition and nutrition counting. The system combines state-of-the-art computer vision techniques with nutritional analysis to help users maintain a balanced diet.

### 👥 Team Members
- **Sarim Khan** (k201682@nu.edu.pk) - 20K-1682
- **Arham Shahbaz** (k201739@nu.edu.pk) - 20K-1739
- **Abbas Ali** (k201620@nu.edu.pk) - 20K-1630

**Supervisor:** Saeeda Kanwal

## 🎯 Key Features

- **Real-time Food Detection**: YOLOv8-based object detection for identifying food items
- **Multi-class Classification**: Vision Transformer (ViT) and EfficientNetB7 for accurate food classification (23+ categories)
- **Weight Estimation**: Advanced depth estimation using 2D-to-3D stereo imaging
- **Nutritional Analysis**: Comprehensive calorie and nutrient calculation
- **Diet Recommendations**: Personalized recipe suggestions based on nutritional goals
- **Mobile Application**: Cross-platform Flutter app for iOS and Android
- **Weekly History Tracking**: Monitor consumption patterns over time

## 🏗️ System Architecture

```
Food Image → Detection (YOLOv8) → Classification (ViT/EfficientNet) 
          → Depth Estimation → Weight Calculation → Nutrient Lookup 
          → Recommendation Engine → User Interface
```

### Technology Stack

#### Machine Learning & AI
- **Object Detection**: YOLOv8
- **Image Classification**: Vision Transformer (ViT), EfficientNetB7
- **Weight Estimation**: 3D Stereo Vision, Depth Estimation
- **Frameworks**: PyTorch, TensorFlow, Keras

#### Mobile Development
- **Framework**: Flutter
- **Target Platforms**: Android, iOS

#### Backend & APIs
- **Nutrition Database**: USDA Nutritional Database
- **Recipe API**: Spoonacular API
- **Computer Vision**: Ultralytics YOLO

#### Tools & Libraries
- Python 3.10+
- OpenCV
- NumPy, Pandas
- Matplotlib
- scikit-learn

## 📁 Repository Structure

```
nutriscore-fyp/
├── notebooks/                    # Jupyter notebooks for ML models
│   ├── classification/          # Food classification models
│   ├── detection/               # YOLO-based food detection
│   ├── estimation/              # Weight and calorie estimation
│   └── integration/             # Complete pipeline integration
├── models/                      # Trained model weights (download separately)
├── mobile-app/                  # Flutter mobile application
│   ├── NutriScore-releasev5.apk
│   └── NutriScore-releasev7.apk
├── backend/                     # Server and API code
│   └── Server.rar              # Backend server files
├── docs/                        # Additional documentation
├── assets/                      # Images and resources
│   ├── images/                 # Project images
│   └── screenshots/            # App screenshots
├── scripts/                     # Utility scripts
├── config/                      # Configuration files
├── requirements.txt            # Python dependencies
└── README.md                   # This file
```

## 🚀 Getting Started

### Prerequisites

- Python 3.10 or higher
- CUDA-capable GPU (recommended for model training)
- Flutter SDK (for mobile app development)
- Node.js (for backend server)

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/nutriscore-fyp.git
cd nutriscore-fyp
```

2. **Install Python dependencies**
```bash
pip install -r requirements.txt
```

3. **Download pre-trained models**
```bash
# Models will be available on Google Drive or model hub
# Follow instructions in models/README.md
```

4. **Set up backend server**
```bash
cd backend
# Extract Server.rar
# Follow backend/README.md for setup instructions
```

5. **Run mobile app**
```bash
# Install the APK on Android device
adb install mobile-app/NutriScore-releasev7.apk
```

## 📊 Methodology

### 1. Image Detection
Utilizes YOLOv8 for real-time object detection with high-resolution pattern recognition to identify food items and complex meal compositions.

### 2. Image Classification
Employs Vision Transformer (ViT) for deep structural analysis, enhancing accuracy in visual data classification across 23+ food categories.

### 3. Weight and Nutrient Estimation
Uses reference objects within images as scale to estimate food size and volume. Converts 2D images into 3D projections to assess food volume, integrating with nutrition data to calculate caloric and nutritional content.

### 4. Diet Recommendation
Generates personalized dietary recommendations based on classified food items and their nutritional estimates, aligned with user consumption patterns and health goals.

## 📱 Mobile Application Features

- **Login/Authentication**: Secure user authentication
- **Home Page**: Quick access to all features
- **Food Image Capture**: Take photos or upload images
- **Food Content Analysis**: View detected items and classifications
- **Calorie Estimation**: Real-time nutritional breakdown
- **Food Suggestions**: Personalized recipe recommendations
- **Weekly History**: Track consumption over time

## 🔬 Models and Performance

### Classification Model
- **Architecture**: Vision Transformer (ViT) / EfficientNetB7
- **Dataset**: Pascal VOC 2008 + Custom Food Dataset
- **Classes**: 23 food categories
- **Training**: Data augmentation, learning rate scheduling, early stopping

### Detection Model
- **Architecture**: YOLOv8
- **Real-time Performance**: ~5-7ms inference time
- **Capabilities**: Multi-object detection, complex meal identification

### Estimation Model
- **Method**: Depth estimation + 3D reconstruction
- **Accuracy**: Weight estimation using reference objects

## 🌐 API Integration

### Spoonacular API
Used for recipe recommendations based on nutritional constraints:
- Search recipes by nutrient ranges (calories, protein, fat, carbs)
- Fetch detailed recipe information
- Provide cooking instructions and ingredient lists

## 📈 Results

The system successfully:
- Detects and classifies food items with high accuracy
- Estimates weight within acceptable margins
- Calculates nutritional values (calories, protein, fat, carbs, cholesterol)
- Provides relevant dietary recommendations
- Delivers results evaluated against USDA nutritional database

## 🤝 Contributing

We welcome contributions! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- FAST-NUCES for providing resources and support
- Supervisor Saeeda Kanwal for guidance
- DrishtiSharma for pre-trained ViT models
- Ultralytics for YOLO framework
- Spoonacular for recipe API

## 📞 Contact

For questions or collaboration opportunities:

- **Sarim Khan**: k201682@nu.edu.pk
- **Arham Shahbaz**: k201739@nu.edu.pk
- **Abbas Ali**: k201620@nu.edu.pk

## 📚 Citation

If you use this project in your research, please cite:

```bibtex
@misc{nutriscore2024,
  title={NutriScore: AI-Powered Food Nutrition Tracking System},
  author={Khan, Sarim and Shahbaz, Arham and Ali, Abbas},
  year={2024},
  institution={FAST-NUCES}
}
```

## 🗺️ Roadmap

- [ ] Expand food categories to 100+ items
- [ ] Add real-time video stream processing
- [ ] Implement user preference learning
- [ ] Multi-language support
- [ ] iOS app release
- [ ] Integration with fitness trackers
- [ ] Community recipe sharing

---

**Made with ❤️ by the NutriScore Team**
