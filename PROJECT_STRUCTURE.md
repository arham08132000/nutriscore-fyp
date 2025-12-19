# NutriScore Project Structure

Complete directory structure of the NutriScore Final Year Project.

```
nutriscore-fyp/
│
├── notebooks/                          # Jupyter notebooks for ML development
│   ├── classification/                 # Food classification models
│   │   ├── tempo2.ipynb               # ViT & EfficientNetB7 training
│   │   └── README.md
│   ├── detection/                     # Object detection models
│   │   ├── cv-food-classification-yolo.ipynb  # YOLOv8 implementation
│   │   └── README.md
│   ├── estimation/                    # Weight & calorie estimation
│   │   ├── Estimation.ipynb          # Depth estimation & volume calculation
│   │   └── README.md
│   ├── integration/                   # Complete pipeline
│   │   ├── Food_Calories_Estimation_20K-1739_20K-1630_20K-1682.ipynb
│   │   └── README.md
│   └── README.md                      # Notebooks overview
│
├── models/                            # Trained model weights
│   ├── classification/               # Food classification models
│   │   ├── bottle.keras
│   │   ├── bowl.keras
│   │   └── [18 more .keras files]
│   ├── detection/                    # YOLO detection models
│   │   ├── yolov8n.pt
│   │   ├── yolov8s.pt
│   │   └── yolov8m.pt
│   ├── estimation/                   # Weight estimation models
│   │   └── depth_estimation.pt
│   └── README.md                     # Model documentation
│
├── mobile-app/                       # Flutter mobile application
│   ├── NutriScore-releasev5.apk     # Previous release
│   ├── NutriScore-releasev7.apk     # Latest release
│   ├── src/                          # Source code (when extracted)
│   │   ├── lib/
│   │   ├── android/
│   │   ├── ios/
│   │   └── pubspec.yaml
│   └── README.md                     # App documentation
│
├── backend/                          # Server and API
│   ├── Server.rar                    # Compressed backend files
│   ├── [Extracted files]             # After extracting Server.rar
│   │   ├── src/
│   │   ├── routes/
│   │   ├── controllers/
│   │   ├── models/
│   │   ├── middleware/
│   │   ├── config/
│   │   ├── package.json
│   │   └── server.js
│   └── README.md                     # Backend documentation
│
├── docs/                             # Additional documentation
│   ├── Architecture.md               # System architecture
│   ├── API_Documentation.md          # API reference
│   ├── Model_Training.md             # Training guides
│   ├── Deployment.md                 # Deployment guide
│   ├── User_Manual.md                # User documentation
│   ├── Developer_Guide.md            # Developer setup
│   ├── Methodology.md                # Technical methodology
│   ├── Results_Analysis.md           # Performance analysis
│   └── README.md                     # Docs overview
│
├── assets/                           # Images and media
│   ├── images/                       # Project images
│   │   ├── FYP_NutriScore.png       # Project poster
│   │   ├── architecture_diagram.png
│   │   └── workflow_diagram.png
│   ├── screenshots/                  # App screenshots
│   │   ├── nutri_recommend.JPG      # Recommendation interface
│   │   ├── home_screen.png
│   │   ├── food_analysis.png
│   │   └── history_page.png
│   └── README.md                     # Assets documentation
│
├── scripts/                          # Utility scripts
│   ├── setup.sh                      # Development setup script
│   ├── train_model.py                # Model training script
│   ├── preprocess_data.py            # Data preprocessing
│   ├── evaluate_model.py             # Model evaluation
│   ├── export_model.py               # Model export utilities
│   └── validate_config.py            # Config validation
│
├── config/                           # Configuration files
│   ├── model_config.yaml             # Model configurations
│   ├── api_config.yaml               # API settings
│   ├── database_config.yaml          # Database settings
│   ├── *.yaml.example               # Example configs
│   └── README.md                     # Config documentation
│
├── tests/                            # Unit and integration tests
│   ├── test_classification.py
│   ├── test_detection.py
│   ├── test_estimation.py
│   ├── test_api.py
│   └── conftest.py
│
├── data/                             # Dataset directory (not in repo)
│   ├── train/
│   ├── test/
│   ├── validation/
│   └── raw/
│
├── logs/                             # Log files (not in repo)
│   ├── training.log
│   ├── api.log
│   └── error.log
│
├── .github/                          # GitHub specific files
│   ├── workflows/
│   │   ├── ci.yml
│   │   └── deploy.yml
│   └── ISSUE_TEMPLATE/
│       ├── bug_report.md
│       └── feature_request.md
│
├── .gitignore                        # Git ignore rules
├── .env.example                      # Environment variables template
├── requirements.txt                  # Python dependencies
├── setup.py                          # Package setup file
├── README.md                         # Main project README
├── LICENSE                           # MIT License
├── CONTRIBUTING.md                   # Contribution guidelines
└── CHANGELOG.md                      # Version history

```

## 📂 Directory Descriptions

### Core Directories

| Directory | Purpose | Size Estimate |
|-----------|---------|---------------|
| `notebooks/` | ML development and experiments | 100-500 MB |
| `models/` | Trained model weights | 5-10 GB |
| `mobile-app/` | Flutter application | 50-100 MB |
| `backend/` | API server code | 10-50 MB |
| `docs/` | Documentation | 5-20 MB |
| `assets/` | Images and screenshots | 1-5 MB |

### Support Directories

| Directory | Purpose |
|-----------|---------|
| `scripts/` | Automation and utilities |
| `config/` | Configuration files |
| `tests/` | Test suites |
| `data/` | Datasets (not in repo) |
| `logs/` | Application logs (not in repo) |

## 🔑 Key Files

### Root Level
- **README.md**: Project overview and getting started
- **requirements.txt**: Python dependencies
- **LICENSE**: MIT License
- **CONTRIBUTING.md**: Contribution guidelines
- **.gitignore**: Files to exclude from git

### Notebooks
- **tempo2.ipynb**: Classification model training
- **cv-food-classification-yolo.ipynb**: YOLO detection
- **Estimation.ipynb**: Weight estimation
- **Food_Calories_Estimation_*.ipynb**: Complete pipeline

### Mobile App
- **NutriScore-releasev7.apk**: Latest Android release
- Source code in `src/` after extraction

### Backend
- **Server.rar**: Compressed backend files
- API routes, controllers, and database models

## 📊 Size Information

### Total Repository Size (without large files)
- **With code only**: ~100 MB
- **With notebooks**: ~500 MB
- **With APKs**: ~650 MB
- **With models**: ~6 GB (models should be downloaded separately)

### Not Included in Repository
- Trained model weights (5-10 GB) - Download separately
- Datasets (varies) - Provide your own or download
- Logs and cache files - Generated during use
- Environment-specific configs - Created from templates

## 🚀 Quick Navigation

### For Users
```
mobile-app/NutriScore-releasev7.apk  → Install the app
README.md                             → Learn about the project
docs/User_Manual.md                   → How to use
```

### For Developers
```
notebooks/                            → ML experiments
scripts/setup.sh                      → Setup environment
CONTRIBUTING.md                       → Contribution guide
docs/Developer_Guide.md               → Development setup
```

### For Researchers
```
docs/Methodology.md                   → Technical approach
docs/Results_Analysis.md              → Performance metrics
notebooks/integration/                → Complete pipeline
assets/images/FYP_NutriScore.png     → Project overview
```

## 📝 File Naming Conventions

- **Python**: `snake_case.py`
- **Notebooks**: `descriptive_name.ipynb`
- **Config**: `service_config.yaml`
- **Docs**: `Title_Case.md`
- **Assets**: `lowercase_with_underscores.png`

## 🔄 Git Workflow

### Tracked Files
- Source code (`.py`, `.dart`, `.js`)
- Notebooks (`.ipynb`)
- Documentation (`.md`)
- Configuration templates (`.example`)
- Small assets (< 5 MB)

### Ignored Files (see .gitignore)
- Model weights (`.keras`, `.pt`)
- Datasets and data files
- Environment configs (`.env`)
- Logs and cache
- Build artifacts
- APK files (distributed separately)

---

**Last Updated**: December 2024
**Version**: 1.0
**Team**: Sarim Khan, Arham Shahbaz, Abbas Ali
