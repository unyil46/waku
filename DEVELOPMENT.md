# 👨‍💻 DEVELOPMENT WORKFLOW

## Daily Development Routine

### Morning Setup (5 min)

```bash
# Pull latest changes
git pull origin develop

# Update dependencies (if needed)
composer update

# Check database migrations
php spark migrate:status

# Start development server
php spark serve

# Start watching logs (new terminal)
tail -f writable/logs/log-$(date +%Y-%m-%d).log
```

---

## Feature Development

### 1. Create Feature Branch

```bash
git checkout develop
git pull origin develop
git checkout -b feature/new-feature-name
```

### 2. Make Changes

- Write code following PSR-12 standards
- Add tests for new functionality
- Update documentation

### 3. Test Your Changes

```bash
# Run all tests
./vendor/bin/phpunit

# Run specific test
./vendor/bin/phpunit tests/unit/NewFeatureTest.php

# Check code style
./vendor/bin/phpcs app/Controllers/NewController.php
```

### 4. Commit Changes

```bash
git add .
git commit -m "Add: new feature description"
```

### 5. Push and Create PR

```bash
git push origin feature/new-feature-name

# Then create Pull Request on GitHub
```

---

## Testing Strategies

### Unit Tests

```php
<?php
namespace Tests\Unit;

use CodeIgniter\Test\CIUnitTestCase;

class ExampleTest extends CIUnitTestCase
{
    public function testExample()
    {
        $this->assertTrue(true);
    }
}
```

### Feature Tests

```php
<?php
namespace Tests\Feature;

use CodeIgniter\Test\FeatureTestTrait;
use CodeIgniter\Test\CIUnitTestCase;

class APITest extends CIUnitTestCase
{
    use FeatureTestTrait;

    public function testLoginEndpoint()
    {
        $result = $this->post('/api/v1/auth/login', [
            'username' => 'admin',
            'password' => 'Admin123!'
        ]);

        $result->assertStatus(200);
        $result->assertJSONFragment(['success' => true]);
    }
}
```

---

## Debugging Tips

### Enable Debug Mode

```bash
# .env
CI_ENVIRONMENT = development
```

### View Logs

```bash
# Real-time log watching
tail -f writable/logs/log-$(date +%Y-%m-%d).log

# Search logs
grep "ERROR" writable/logs/log-*.log
```

### Database Query Logging

```php
// In your controller
$db = \Config\Database::connect();
$db->setDebug(true);

// Your queries here

// View last query
echo $db->getLastQuery();
```

### API Request/Response Debugging

```bash
# Test with verbose output
curl -v http://localhost:8080/api/v1/endpoint

# Save response to file
curl http://localhost:8080/api/v1/endpoint > response.json
```

---

## Code Quality

### Run Code Sniffer

```bash
./vendor/bin/phpcs --standard=PSR12 app/
```

### Fix Code Style

```bash
./vendor/bin/phpcbf --standard=PSR12 app/
```

### Static Analysis (if installed)

```bash
./vendor/bin/phpstan analyse app/
```

---

## Git Workflow

### Branch Strategy

```
main (production)
  └── develop (staging)
        ├── feature/user-management
        ├── feature/message-templates
        └── bugfix/webhook-issue
```

### Commit Message Convention

```
Add: New feature
Fix: Bug fix
Update: Modify existing feature
Remove: Delete feature/code
Refactor: Code improvement
Test: Add/update tests
Docs: Documentation update
```

---

## Pre-deployment Checklist

- [ ] All tests passing
- [ ] Code follows PSR-12 standards
- [ ] No debug code left
- [ ] Documentation updated
- [ ] .env.example updated (if new config added)
- [ ] Database migrations created
- [ ] Changelog updated
- [ ] PR reviewed and approved

---

## Common Commands

```bash
# Clear cache
php spark cache:clear

# Run migrations
php spark migrate

# Rollback migration
php spark migrate:rollback

# Create new migration
php spark make:migration AddUsersTable

# Create new controller
php spark make:controller UserController

# Create new model
php spark make:model UserModel

# Run seeder
php spark db:seed UserSeeder

# List routes
php spark routes
```

---

## IDE Setup (VS Code)

### Recommended Extensions

- PHP Intelephense
- PHP Debug
- GitLens
- REST Client
- EditorConfig

### Workspace Settings

```json
{
  "php.suggest.basic": false,
  "editor.formatOnSave": true,
  "files.associations": {
    "*.php": "php"
  }
}
```

---

**Happy Coding! 💻**
