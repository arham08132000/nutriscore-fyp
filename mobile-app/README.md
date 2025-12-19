# NutriScore Mobile Application

Flutter-based cross-platform mobile application for food nutrition tracking.

## 📱 Available Versions

### NutriScore-releasev7.apk (Latest)
- **Version**: 7.0
- **Platform**: Android
- **Status**: Production Release
- **Features**:
  - Enhanced UI/UX
  - Improved food detection accuracy
  - Real-time calorie calculation
  - Weekly history tracking
  - Recipe recommendations

### NutriScore-releasev5.apk
- **Version**: 5.0
- **Platform**: Android
- **Status**: Previous Stable Release
- **Note**: Use v7 for latest features

## 🚀 Installation

### For Users

1. **Download the APK**
   - Download `NutriScore-releasev7.apk` from this repository

2. **Enable Unknown Sources** (if not already enabled)
   - Go to Settings → Security
   - Enable "Unknown Sources" or "Install unknown apps"

3. **Install the App**
   - Open the downloaded APK file
   - Tap "Install"
   - Open the app once installation is complete

### For Developers

```bash
# Clone the repository
git clone https://github.com/yourusername/nutriscore-fyp.git

# Navigate to mobile app directory
cd nutriscore-fyp/mobile-app

# Install Flutter dependencies (source code needed)
flutter pub get

# Run on connected device
flutter run

# Build APK
flutter build apk --release
```

## 🎯 App Features

### 1. **Login & Authentication**
- Secure user authentication
- Profile management
- Personal data storage

### 2. **Home Page**
- Quick access dashboard
- Recent analysis history
- Nutrition summary

### 3. **Food Image Capture**
- Camera integration
- Gallery upload support
- Real-time image preview

### 4. **Food Detection & Classification**
- AI-powered food recognition
- Multi-item detection
- Confidence scores

### 5. **Calorie Estimation**
- Real-time nutritional breakdown
- Macronutrient distribution
  - Proteins
  - Fats (Total & Saturated)
  - Carbohydrates
  - Cholesterol
- Weight estimation

### 6. **Food Suggestions**
- Personalized recipe recommendations
- Nutritional goal-based filtering
- Spoonacular API integration
- Detailed recipe information

### 7. **Weekly History**
- Track consumption patterns
- Daily calorie intake graphs
- Nutritional trends
- Export reports

## 📸 Screenshots

See `../assets/screenshots/` for app screenshots including:
- `nutri_recommend.JPG`: Recipe recommendation interface

## 🔧 Technical Details

### Built With
- **Framework**: Flutter
- **Language**: Dart
- **Minimum Android Version**: Android 6.0 (API 23)
- **Target Android Version**: Android 13 (API 33)

### Backend Integration
- RESTful API communication
- Image upload and processing
- Real-time data synchronization

### APIs Used
- Custom ML Model API (Food Detection & Classification)
- Spoonacular API (Recipe Recommendations)
- USDA Nutrition Database

## 📋 Permissions Required

The app requires the following permissions:

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.INTERNET" />
```

- **Camera**: Capture food images
- **Storage**: Read/Write images from gallery
- **Internet**: API communication and data sync

## 🐛 Known Issues

### Version 7.0
- None reported yet

### Version 5.0
- Occasional camera crash on some devices (Fixed in v7)
- Slow loading on 2G networks (Optimized in v7)

## 🔄 Update History

### Version 7.0 (Latest)
- ✅ Improved UI/UX design
- ✅ Enhanced food detection accuracy
- ✅ Faster image processing
- ✅ Added weekly history charts
- ✅ Bug fixes and performance improvements

### Version 5.0
- ✅ Initial stable release
- ✅ Core features implemented
- ✅ Basic food detection and calorie estimation

## 🔐 Privacy & Security

- User data is encrypted
- Images are processed securely
- No data shared with third parties
- Local storage for sensitive information
- Option to delete account and all data

## 🚧 Future Updates

- [ ] iOS version release
- [ ] Barcode scanning for packaged foods
- [ ] Meal planning feature
- [ ] Social sharing capabilities
- [ ] Integration with fitness trackers
- [ ] Offline mode support
- [ ] Multi-language support

## 📞 Support

For app-related issues or feedback:

- Email: k201682@nu.edu.pk
- Create an issue on GitHub
- Contact development team

## 🤝 Contributing

To contribute to mobile app development:

1. Set up Flutter development environment
2. Fork the repository
3. Create a feature branch
4. Submit pull request with detailed description

## 📄 License

This mobile application is part of the NutriScore project and follows the same MIT License.

---

**Download the latest version and start tracking your nutrition today! 🥗📱**
