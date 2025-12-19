# Configuration Files

This directory contains configuration files for the NutriScore project.

## 📁 Files

### model_config.yaml
Configuration for machine learning models

```yaml
classification:
  model_type: "EfficientNetB7"
  input_shape: [200, 200, 3]
  num_classes: 23
  learning_rate: 0.0001
  batch_size: 16
  epochs: 10
  
detection:
  model_type: "YOLOv8"
  variant: "yolov8n"
  confidence_threshold: 0.5
  iou_threshold: 0.45
  
estimation:
  depth_estimation_enabled: true
  reference_object_size: 100  # mm
  volume_calculation_method: "3d_reconstruction"
```

### api_config.yaml
API endpoints and keys (template)

```yaml
spoonacular:
  api_key: "YOUR_API_KEY_HERE"
  base_url: "https://api.spoonacular.com/recipes"
  
usda:
  api_key: "YOUR_USDA_KEY_HERE"
  base_url: "https://api.nal.usda.gov/fdc/v1"
  
backend:
  host: "localhost"
  port: 3000
  api_version: "v1"
```

### database_config.yaml
Database configuration

```yaml
mongodb:
  host: "localhost"
  port: 27017
  database: "nutriscore"
  collections:
    - users
    - food_logs
    - nutrition_data
    
postgres:
  host: "localhost"
  port: 5432
  database: "nutriscore"
  user: "admin"
```

## 🔐 Security Notes

- **DO NOT** commit actual API keys to git
- Use environment variables for sensitive data
- Copy `*.yaml.example` to `*.yaml` and add your keys
- `*.yaml` files (with real keys) are in `.gitignore`

## 🚀 Usage

### Loading Configuration in Python

```python
import yaml

with open('config/model_config.yaml', 'r') as f:
    config = yaml.safe_load(f)

learning_rate = config['classification']['learning_rate']
```

### Using Environment Variables

```python
import os
from dotenv import load_dotenv

load_dotenv()

api_key = os.getenv('SPOONACULAR_API_KEY')
```

## 📝 Creating Your Configuration

1. Copy example files:
```bash
cp config/api_config.yaml.example config/api_config.yaml
```

2. Edit with your values:
```bash
nano config/api_config.yaml
```

3. Never commit the actual config:
```bash
git add config/*.example
# config/*.yaml is already in .gitignore
```

## 🔧 Configuration Validation

Run validation script:
```bash
python scripts/validate_config.py
```

This checks:
- Required fields present
- Valid data types
- API keys format
- Database connectivity

## 📚 Documentation

For detailed configuration options, see:
- [Model Configuration Guide](../docs/Model_Configuration.md)
- [API Setup Guide](../docs/API_Setup.md)
- [Database Setup](../backend/README.md#database-setup)

---

**Remember**: Keep your API keys secret! 🔒
