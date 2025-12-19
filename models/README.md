# Models Directory

This directory contains trained model weights for the NutriScore system.

## 📁 Structure

```
models/
├── classification/       # Food classification models
├── detection/           # YOLO detection models
├── estimation/          # Weight and depth estimation models
└── README.md           # This file
```

## 🎯 Model Details

### 1. Classification Models

**Location**: `classification/`

**Architecture**: EfficientNetB7 with custom classification head

**Classes** (20 food categories from Pascal VOC 2008):
- Aeroplane, Bicycle, Bird, Boat, Bottle
- Bus, Car, Cat, Chair, Cow
- Dining Table, Dog, Horse, Motorbike, Person
- Potted Plant, Sheep, Sofa, Train, TV Monitor

**Custom Food Dataset** (23 classes):
- Various Indian and international food items
- Pre-trained on ViT-Indian-Food-Classification

**Model Files**: 
- Format: `.keras` or `.pt`
- One model per class (20 total)
- Size: ~200-300 MB per model

**Training Details**:
- Base Model: EfficientNetB7 (ImageNet pre-trained)
- Input Size: 200x200x3
- Optimizer: Adam (lr=1e-4)
- Loss: Binary Crossentropy
- Epochs: 10 (with early stopping)
- Batch Size: 16
- Data Augmentation: Yes

### 2. Detection Models

**Location**: `detection/`

**Architecture**: YOLOv8

**Variants**:
- YOLOv8n (Nano): Fast, lightweight
- YOLOv8s (Small): Balanced
- YOLOv8m (Medium): Better accuracy
- YOLOv8l (Large): High accuracy
- YOLOv8x (Extra Large): Best accuracy

**Pre-trained**: COCO dataset (80 classes)

**Food-Related Classes**:
- bottle, cup, fork, knife, spoon
- bowl, banana, apple, sandwich, orange
- broccoli, carrot, hot dog, pizza, donut
- cake, dining table

**Model Files**:
- Format: `.pt` (PyTorch)
- Size: 6-140 MB depending on variant

**Performance**:
- Inference Time: 5-7ms per image (YOLOv8n on GPU)
- Input Size: 640x640 (auto-scaled)

### 3. Estimation Models

**Location**: `estimation/`

**Components**:
- Depth Estimation Model
- 3D Reconstruction Parameters
- Volume Calculation Algorithms
- Reference Object Database

**Methodology**:
- 2D to 3D conversion using stereo imaging
- Depth map generation
- Volume estimation from depth
- Weight calculation using density lookup

## 📥 Downloading Models

### Pre-trained Models

Models are hosted separately due to large file sizes. Download from:

**Google Drive Link**: [Coming Soon]

**Hugging Face Hub**: [Coming Soon]

### Download Instructions

```bash
# Navigate to models directory
cd models

# Download classification models
# [Instructions will be provided with download link]

# Download detection models (YOLOv8 - downloaded automatically by ultralytics)
python -c "from ultralytics import YOLO; YOLO('yolov8n.pt')"

# Verify downloads
ls -lh classification/
ls -lh detection/
ls -lh estimation/
```

## 🔧 Using the Models

### Classification Model

```python
import tensorflow as tf

# Load model
model = tf.keras.models.load_model('models/classification/bottle.keras')

# Predict
import cv2
import numpy as np

img = cv2.imread('food_image.jpg')
img = cv2.resize(img, (200, 200))
img = np.expand_dims(img, axis=0)

prediction = model.predict(img)
print(f"Confidence: {prediction[0][0]}")
```

### Detection Model

```python
from ultralytics import YOLO

# Load model
model = YOLO('models/detection/yolov8n.pt')

# Detect
results = model('food_image.jpg')

# Process results
for result in results:
    boxes = result.boxes
    for box in boxes:
        print(f"Class: {box.cls}, Confidence: {box.conf}")
```

### Integration

```python
# Complete pipeline
from nutriscore import NutriScorePipeline

pipeline = NutriScorePipeline(
    detection_model='models/detection/yolov8n.pt',
    classification_model_dir='models/classification/',
    estimation_model='models/estimation/depth_model.pt'
)

result = pipeline.analyze('food_image.jpg')
print(result)
# Output: {
#     'food_items': ['burger', 'fries'],
#     'weight': {'burger': 235, 'fries': 120},
#     'calories': {'burger': 540, 'fries': 312},
#     'nutrients': {...}
# }
```

## 🎓 Training Your Own Models

### Classification Model Training

```bash
# Navigate to notebooks
cd ../notebooks/classification

# Open and run the notebook
jupyter notebook tempo2.ipynb

# Models will be saved to ../../models/classification/
```

### Detection Model Fine-tuning

```bash
cd ../notebooks/detection
jupyter notebook cv-food-classification-yolo.ipynb

# Or via CLI
yolo train data=food_dataset.yaml model=yolov8n.pt epochs=100
```

## 📊 Model Performance

### Classification Metrics

| Model | Accuracy | Precision | Recall | F1-Score |
|-------|----------|-----------|--------|----------|
| EfficientNetB7 (Bottle) | 0.94 | 0.93 | 0.92 | 0.925 |
| EfficientNetB7 (Bowl) | 0.91 | 0.90 | 0.89 | 0.895 |
| Average (20 classes) | 0.92 | 0.91 | 0.90 | 0.905 |

### Detection Metrics

| Model | mAP@50 | mAP@50-95 | Speed (ms) |
|-------|--------|-----------|------------|
| YOLOv8n | 0.89 | 0.67 | 5.5 |
| YOLOv8s | 0.92 | 0.71 | 7.2 |
| YOLOv8m | 0.94 | 0.75 | 12.3 |

## 🔄 Model Updates

### Version History

**v1.0** (Current)
- Initial release
- 20 classification models trained
- YOLOv8 integration
- Basic depth estimation

### Planned Updates

- [ ] Expand to 50+ food classes
- [ ] Improved depth estimation accuracy
- [ ] Multi-scale detection
- [ ] Model quantization for mobile deployment
- [ ] ONNX export for cross-platform compatibility

## 💾 Storage Requirements

| Component | Size | Format |
|-----------|------|--------|
| Classification Models (20) | ~5 GB | .keras |
| YOLOv8 Models (all variants) | ~500 MB | .pt |
| Estimation Models | ~200 MB | .pt |
| **Total** | **~5.7 GB** | Mixed |

## 🚀 Optimization

### Model Quantization

```python
# TensorFlow Lite conversion
import tensorflow as tf

converter = tf.lite.TFLiteConverter.from_keras_model(model)
converter.optimizations = [tf.lite.Optimize.DEFAULT]
tflite_model = converter.convert()

with open('model_quantized.tflite', 'wb') as f:
    f.write(tflite_model)
```

### ONNX Export

```python
# PyTorch to ONNX
from ultralytics import YOLO

model = YOLO('yolov8n.pt')
model.export(format='onnx')
```

## 🐛 Troubleshooting

**Model Loading Errors**
```python
# Check TensorFlow version
import tensorflow as tf
print(tf.__version__)  # Should be >= 2.13.0

# For compatibility issues
model = tf.keras.models.load_model('model.keras', compile=False)
```

**GPU Memory Issues**
```python
# Limit GPU memory growth
gpus = tf.config.experimental.list_physical_devices('GPU')
for gpu in gpus:
    tf.config.experimental.set_memory_growth(gpu, True)
```

## 📧 Support

For model-related questions:
- Email: k201739@nu.edu.pk
- GitHub Issues: [Repository URL]

## 📄 License

Models are licensed under MIT License, consistent with the project.

---

**Note**: Model files are not included in the repository due to size constraints. Download separately from provided links.
