# 📝 MANUAL REPOSITORY SETUP

If you prefer to set up the repository manually, follow these steps:

## Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `whatsapp-gateway`
3. Description: "WhatsApp Business API Gateway for internal applications"
4. Visibility: Private (recommended) or Public
5. **Do NOT initialize** with README, .gitignore, or license
6. Click "Create repository"

## Step 2: Initialize Local Repository

```bash
# Navigate to project directory
cd /path/to/whatsapp-gateway

# Initialize Git
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: WhatsApp Gateway project setup"

# Rename branch to main
git branch -M main

# Add remote repository
git remote add origin https://github.com/YOUR_USERNAME/whatsapp-gateway.git

# Push to GitHub
git push -u origin main
```

## Step 3: Create Develop Branch

```bash
# Create and switch to develop branch
git checkout -b develop

# Push develop branch
git push -u origin develop
```

## Step 4: Set Default Branch (Optional)

1. Go to repository on GitHub
2. Settings → Branches
3. Change default branch to `develop` (if you want)
4. Protect `main` branch (require pull request reviews)

## Step 5: Configure GitHub Secrets (for CI/CD)

1. Go to repository Settings
2. Secrets and variables → Actions
3. Add these secrets:
   - `FTP_SERVER`: ftp.yourdomain.com
   - `FTP_USERNAME`: your_ftp_username
   - `FTP_PASSWORD`: your_ftp_password
   - `SSH_HOST`: your_server_ip
   - `SSH_USERNAME`: your_ssh_username
   - `SSH_PASSWORD`: your_ssh_password

## Step 6: Enable GitHub Actions

1. Go to repository → Actions tab
2. Enable workflows if prompted
3. Workflows will run automatically on push

## Step 7: Clone on Other Machines

```bash
# Clone repository
git clone https://github.com/YOUR_USERNAME/whatsapp-gateway.git

# Install dependencies
cd whatsapp-gateway
composer install

# Setup environment
cp .env.example .env
# Edit .env with your credentials

# Follow QUICK_START.md for remaining setup
```

---

## Verify Repository Structure

Your repository should have this structure:

```
whatsapp-gateway/
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── deploy.yml
├── docs/
├── app/
├── public/
├── tests/
├── writable/
├── .env.example
├── .gitignore
├── composer.json
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── QUICK_START.md
├── DEVELOPMENT.md
└── whatsapp_gateway_schema.sql
```

---

## Git Commands Reference

### Daily Workflow

```bash
# Start new feature
git checkout develop
git pull origin develop
git checkout -b feature/feature-name

# Make changes and commit
git add .
git commit -m "Add: feature description"

# Push feature branch
git push origin feature/feature-name

# Create Pull Request on GitHub

# After merge, update local
git checkout develop
git pull origin develop
git branch -d feature/feature-name
```

### Common Commands

```bash
# Check status
git status

# View commit history
git log --oneline

# Discard changes
git checkout -- filename

# Undo last commit (keep changes)
git reset --soft HEAD~1

# Update from remote
git pull origin branch-name

# View remote URL
git remote -v
```

---

## Troubleshooting

### Issue: Authentication Failed

**Solution 1: Use Personal Access Token**
```bash
# GitHub Settings → Developer settings → Personal access tokens
# Generate new token with 'repo' scope
# Use token as password when pushing
```

**Solution 2: Use SSH**
```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your_email@example.com"

# Add to GitHub (Settings → SSH keys)
cat ~/.ssh/id_ed25519.pub

# Change remote to SSH
git remote set-url origin git@github.com:YOUR_USERNAME/whatsapp-gateway.git
```

### Issue: Large Files

```bash
# If you accidentally added large files
git rm --cached large_file.zip
echo "large_file.zip" >> .gitignore
git commit -m "Remove large file"
```

### Issue: Merge Conflicts

```bash
# Pull latest changes
git pull origin develop

# Resolve conflicts in files
# Look for <<<<<<< HEAD markers

# After resolving
git add .
git commit -m "Resolve merge conflicts"
```

---

**Repository setup complete! 🎉**
