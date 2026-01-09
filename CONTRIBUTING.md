# Contributing to WhatsApp Gateway

Thank you for considering contributing to this project! 🎉

## How to Contribute

### Reporting Bugs

1. Check if the bug has already been reported in [Issues](https://github.com/yourusername/whatsapp-gateway/issues)
2. If not, create a new issue with:
   - Clear title and description
   - Steps to reproduce
   - Expected vs actual behavior
   - Screenshots if applicable
   - Environment details (PHP version, OS, etc)

### Suggesting Features

1. Check existing [Issues](https://github.com/yourusername/whatsapp-gateway/issues)
2. Create new issue with `feature request` label
3. Describe the feature and use cases
4. Explain why it would be useful

### Pull Requests

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **Make your changes**
   - Follow PSR-12 coding standards
   - Add tests for new features
   - Update documentation

4. **Commit your changes**
   ```bash
   git commit -m "Add: amazing feature description"
   ```

5. **Push to your fork**
   ```bash
   git push origin feature/amazing-feature
   ```

6. **Create Pull Request**
   - Clear title and description
   - Reference related issues
   - Include test results

## Development Setup

```bash
# Clone repository
git clone https://github.com/yourusername/whatsapp-gateway.git
cd whatsapp-gateway

# Install dependencies
composer install

# Setup environment
cp .env.example .env

# Run tests
./vendor/bin/phpunit
```

## Coding Standards

- Follow **PSR-12** coding style
- Use **type hints** for parameters and return types
- Write **PHPDoc** comments for classes and methods
- Keep methods **short and focused**
- Write **meaningful variable names**

## Commit Message Guidelines

```
Type: Short description

Detailed description (optional)

Types:
- Add: New feature
- Fix: Bug fix
- Update: Update existing feature
- Remove: Remove feature/code
- Refactor: Code refactoring
- Test: Add/update tests
- Docs: Documentation changes
```

## Testing

```bash
# Run all tests
./vendor/bin/phpunit

# Run specific test
./vendor/bin/phpunit tests/unit/UserModelTest.php

# Generate coverage
./vendor/bin/phpunit --coverage-html coverage/
```

## Questions?

Feel free to ask questions in [Discussions](https://github.com/yourusername/whatsapp-gateway/discussions)

Thank you for contributing! 🙏
