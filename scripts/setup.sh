#!/bin/bash

# NutriScore Setup Script
# This script sets up the development environment for NutriScore

set -e  # Exit on error

echo "====================================="
echo "NutriScore Development Setup"
echo "====================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check Python version
echo "Checking Python version..."
PYTHON_VERSION=$(python3 --version 2>&1 | awk '{print $2}')
REQUIRED_VERSION="3.10"

if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$PYTHON_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then 
    echo -e "${RED}Error: Python 3.10 or higher is required${NC}"
    echo "Current version: $PYTHON_VERSION"
    exit 1
fi
echo -e "${GREEN}✓ Python $PYTHON_VERSION detected${NC}"
echo ""

# Create virtual environment
echo "Creating virtual environment..."
if [ ! -d "venv" ]; then
    python3 -m venv venv
    echo -e "${GREEN}✓ Virtual environment created${NC}"
else
    echo -e "${YELLOW}! Virtual environment already exists${NC}"
fi
echo ""

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate
echo -e "${GREEN}✓ Virtual environment activated${NC}"
echo ""

# Upgrade pip
echo "Upgrading pip..."
pip install --upgrade pip setuptools wheel
echo -e "${GREEN}✓ pip upgraded${NC}"
echo ""

# Install requirements
echo "Installing Python dependencies..."
if [ -f "requirements.txt" ]; then
    pip install -r requirements.txt
    echo -e "${GREEN}✓ Dependencies installed${NC}"
else
    echo -e "${RED}Error: requirements.txt not found${NC}"
    exit 1
fi
echo ""

# Create necessary directories
echo "Creating project directories..."
mkdir -p models/classification
mkdir -p models/detection
mkdir -p models/estimation
mkdir -p data/train
mkdir -p data/test
mkdir -p data/validation
mkdir -p logs
echo -e "${GREEN}✓ Directories created${NC}"
echo ""

# Check for CUDA
echo "Checking for CUDA availability..."
python3 -c "import torch; print('CUDA available:', torch.cuda.is_available())"
echo ""

# Download YOLOv8 model
echo "Downloading YOLOv8 model..."
python3 -c "from ultralytics import YOLO; YOLO('yolov8n.pt')" 2>/dev/null || echo -e "${YELLOW}! YOLOv8 will be downloaded on first use${NC}"
echo ""

# Setup complete
echo "====================================="
echo -e "${GREEN}Setup Complete!${NC}"
echo "====================================="
echo ""
echo "Next steps:"
echo "1. Activate virtual environment: source venv/bin/activate"
echo "2. Navigate to notebooks: cd notebooks"
echo "3. Start Jupyter: jupyter notebook"
echo ""
echo "For mobile app development:"
echo "1. Install Flutter SDK"
echo "2. Navigate to mobile-app directory"
echo "3. Run: flutter pub get"
echo ""
echo "For backend setup:"
echo "1. Extract Server.rar from backend/"
echo "2. Follow backend/README.md instructions"
echo ""
echo -e "${GREEN}Happy coding! 🚀${NC}"
