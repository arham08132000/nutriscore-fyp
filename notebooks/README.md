# Notebooks Directory

This directory contains all Jupyter notebooks for the NutriScore project, organized by functionality.

## 📁 Structure

### 1. Classification (`classification/`)
Contains notebooks for food image classification models.

- **`tempo2.ipynb`**: Vision Transformer (ViT) and EfficientNetB7 training
  - Dataset: Pascal VOC 2008 (20 food categories)
  - Models: EfficientNetB7 with transfer learning
  - Features: Data augmentation, learning rate scheduling, early stopping
  - Output: 20 trained model files for different food classes

### 2. Detection (`detection/`)
Contains notebooks for food object detection.

- **`cv-food-classification-yolo.ipynb`**: YOLOv8 Food Detection
  - Pre-trained YOLOv8 models for real-time food detection
  - Supports multiple food items in a single image
  - Fast inference time (~5-7ms per image)
  - Can detect: bowls, cups, bottles, dining tables, food items, etc.

### 3. Estimation (`estimation/`)
Contains notebooks for weight and calorie estimation.

- **`Estimation.ipynb`**: Weight and Nutrient Calculation
  - Depth estimation from 2D images
  - 3D volume reconstruction
  - Weight calculation using reference objects
  - Nutritional value lookup and calculation
  - Integration with USDA database

### 4. Integration (`integration/`)
Contains notebooks that combine all modules into a complete pipeline.

- **`Food_Calories_Estimation_20K-1739_20K-1630_20K-1682.ipynb`**: Complete Pipeline
  - Combines classification, detection, and estimation
  - End-to-end food analysis workflow
  - Team members: Arham Shahbaz, Abbas Ali, Sarim Khan
  - Modules:
    - Classification Module (ViT-based)
    - Weight Estimation Module
    - Calories Estimation Module
    - Complete Pipeline Integration

## 🚀 Running the Notebooks

### Prerequisites
```bash
pip install -r ../requirements.txt
```

### GPU Setup
Most notebooks benefit from GPU acceleration. Ensure you have:
- CUDA-capable GPU
- CUDA toolkit installed
- cuDNN configured

### Running Order

For training from scratch:
1. Start with `detection/cv-food-classification-yolo.ipynb` for food detection
2. Then run `classification/tempo2.ipynb` for classification training
3. Run `estimation/Estimation.ipynb` for weight and calorie models
4. Finally, use `integration/Food_Calories_Estimation_20K-1739_20K-1630_20K-1682.ipynb` for the complete pipeline

For inference only:
- Use the integration notebook with pre-trained models

## 📊 Datasets

### Required Datasets
1. **Pascal VOC 2008**: Automatically downloaded in notebooks
   - URL: http://host.robots.ox.ac.uk/pascal/VOC/voc2008/
   
2. **Custom Food Dataset**: Small_Food dataset (23 classes)
   - Place in `D:\Projects\FYP\Datasets\Small_Food\`
   - Structure:
     ```
     Small_Food/
     ├── train/
     ├── test/
     └── validation/
     ```

3. **Pre-trained Models**:
   - ViT: `DrishtiSharma/finetuned-ViT-Indian-Food-Classification-v3`
   - YOLOv8: Downloaded automatically via ultralytics

## 🎯 Model Outputs

### Classification Models
- Location: `../models/classification/`
- Format: `.keras` or `.pt` files
- One model per food class (20 models total)

### Detection Models
- Location: `../models/detection/`
- Format: `.pt` (PyTorch)
- YOLOv8 weights

### Estimation Models
- Location: `../models/estimation/`
- Depth estimation models and calibration parameters

## 📝 Notes

### Performance Tips
1. Use GPU for training (essential for ViT and EfficientNet)
2. Batch size: 16-32 (adjust based on GPU memory)
3. Enable mixed precision training for faster computation
4. Use data augmentation to improve generalization

### Common Issues

**Out of Memory Errors**
```python
# Reduce batch size
batch_size = 8  # instead of 16 or 32
```

**Slow Training**
```python
# Enable GPU
device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
model.to(device)
```

**Module Import Errors**
```bash
pip install --upgrade -r ../requirements.txt
```

## 🔗 External Resources

- [YOLOv8 Documentation](https://docs.ultralytics.com/)
- [Hugging Face Transformers](https://huggingface.co/docs/transformers/)
- [Pascal VOC Dataset](http://host.robots.ox.ac.uk/pascal/VOC/)
- [EfficientNet Paper](https://arxiv.org/abs/1905.11946)
- [Vision Transformer Paper](https://arxiv.org/abs/2010.11929)

## 📧 Support

For issues related to notebooks, contact:
- Sarim Khan: k201682@nu.edu.pk
- Arham Shahbaz: k201739@nu.edu.pk
- Abbas Ali: k201620@nu.edu.pk
