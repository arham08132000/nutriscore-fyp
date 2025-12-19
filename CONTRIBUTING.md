# Contributing to NutriScore

First off, thank you for considering contributing to NutriScore! It's people like you that make NutriScore such a great tool.

## Code of Conduct

This project and everyone participating in it is governed by our commitment to creating a welcoming and inclusive environment. By participating, you are expected to uphold this code.

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the existing issues list as you might find out that you don't need to create one. When you are creating a bug report, please include as many details as possible:

* **Use a clear and descriptive title**
* **Describe the exact steps which reproduce the problem**
* **Provide specific examples to demonstrate the steps**
* **Describe the behavior you observed after following the steps**
* **Explain which behavior you expected to see instead and why**
* **Include screenshots or animated GIFs if possible**
* **Include your environment details** (OS, Python version, etc.)

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, please include:

* **Use a clear and descriptive title**
* **Provide a step-by-step description of the suggested enhancement**
* **Provide specific examples to demonstrate the steps**
* **Describe the current behavior and explain which behavior you expected to see instead**
* **Explain why this enhancement would be useful**

### Pull Requests

* Fill in the required template
* Do not include issue numbers in the PR title
* Follow the Python/Dart style guides
* Include thoughtfully-worded, well-structured tests
* Document new code
* End all files with a newline

## Development Setup

### Prerequisites

```bash
# Python 3.10+
python --version

# Git
git --version

# Flutter (for mobile development)
flutter --version
```

### Setting Up Development Environment

1. **Fork and Clone**
```bash
git clone https://github.com/YOUR-USERNAME/nutriscore-fyp.git
cd nutriscore-fyp
```

2. **Create Virtual Environment**
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

3. **Install Dependencies**
```bash
pip install -r requirements.txt
```

4. **Create a Branch**
```bash
git checkout -b feature/your-feature-name
```

## Style Guides

### Python Style Guide

* Follow [PEP 8](https://www.python.org/dev/peps/pep-0008/)
* Use 4 spaces for indentation
* Maximum line length: 88 characters (Black formatter)
* Use docstrings for all public modules, functions, classes, and methods

Example:
```python
def analyze_food_image(image_path: str, model_path: str) -> dict:
    """
    Analyze a food image and return nutritional information.
    
    Args:
        image_path: Path to the food image file
        model_path: Path to the trained model
        
    Returns:
        Dictionary containing nutritional information
        
    Raises:
        FileNotFoundError: If image_path does not exist
        ValueError: If image format is not supported
    """
    # Implementation
    pass
```

### Dart Style Guide (Flutter)

* Follow [Effective Dart](https://dart.dev/guides/language/effective-dart)
* Use 2 spaces for indentation
* Use meaningful variable names
* Document public APIs

### Commit Message Guidelines

* Use the present tense ("Add feature" not "Added feature")
* Use the imperative mood ("Move cursor to..." not "Moves cursor to...")
* Limit the first line to 72 characters or less
* Reference issues and pull requests liberally after the first line

Example:
```
Add food detection using YOLOv8

- Implement YOLOv8 integration
- Add preprocessing pipeline
- Update documentation

Fixes #123
```

## Testing

### Running Tests

```bash
# Python tests
pytest tests/

# With coverage
pytest --cov=nutriscore tests/
```

### Writing Tests

* Write tests for all new features
* Maintain test coverage above 80%
* Use descriptive test names

Example:
```python
def test_food_classification_with_valid_image():
    """Test food classification with a valid image."""
    image = load_test_image("burger.jpg")
    result = classify_food(image)
    assert result["class"] == "burger"
    assert result["confidence"] > 0.8
```

## Documentation

* Update README.md if you change functionality
* Update relevant documentation in `docs/`
* Add docstrings to new functions and classes
* Include code examples where appropriate

## Project Structure Guidelines

### Adding New Notebooks

Place in appropriate subdirectory:
* `notebooks/classification/` - Classification models
* `notebooks/detection/` - Detection models
* `notebooks/estimation/` - Estimation models
* `notebooks/integration/` - Pipeline integration

### Adding New Models

* Save to appropriate `models/` subdirectory
* Update `models/README.md` with model details
* Include model performance metrics
* Provide usage examples

### Adding New Features to Mobile App

* Follow Flutter best practices
* Update `mobile-app/README.md`
* Include screenshots if UI changes
* Test on multiple devices/emulators

## Review Process

1. **Automated Checks**: Your PR will be automatically tested
2. **Code Review**: Maintainers will review your code
3. **Feedback**: Address any requested changes
4. **Approval**: Once approved, your PR will be merged

## Community

* Join our discussions in Issues
* Ask questions - no question is too small
* Help others when you can

## Recognition

Contributors will be added to our README.md file. Thank you for your contributions!

## Questions?

Feel free to reach out:
* Email: k201682@nu.edu.pk
* Create an issue with the `question` label

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

---

**Thank you for contributing to NutriScore! 🥗🚀**
