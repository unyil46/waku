#!/bin/bash

# WhatsApp Gateway - Repository Initialization Script
# This script will help you create and push your repository to GitHub

echo "🚀 WhatsApp Gateway - Repository Setup"
echo "======================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Step 1: Check prerequisites
echo -e "${BLUE}Step 1: Checking prerequisites...${NC}"

# Check Git
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ Git is not installed. Please install Git first.${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Git is installed${NC}"

# Check if .git already exists
if [ -d ".git" ]; then
    echo -e "${YELLOW}⚠️  Git repository already initialized${NC}"
    read -p "Do you want to reinitialize? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf .git
        echo -e "${GREEN}✅ Removed existing .git directory${NC}"
    else
        echo -e "${YELLOW}Skipping git initialization${NC}"
        exit 0
    fi
fi

# Step 2: Get GitHub repository details
echo ""
echo -e "${BLUE}Step 2: GitHub Repository Information${NC}"
echo "You need to create a repository on GitHub first"
echo "Go to: https://github.com/new"
echo ""

read -p "Enter your GitHub username: " github_username
read -p "Enter repository name (e.g., whatsapp-gateway): " repo_name

if [ -z "$github_username" ] || [ -z "$repo_name" ]; then
    echo -e "${RED}❌ Username and repository name are required${NC}"
    exit 1
fi

repo_url="https://github.com/${github_username}/${repo_name}.git"

# Step 3: Initialize Git
echo ""
echo -e "${BLUE}Step 3: Initializing Git repository...${NC}"

git init
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Git initialized${NC}"
else
    echo -e "${RED}❌ Failed to initialize Git${NC}"
    exit 1
fi

# Step 4: Create initial commit
echo ""
echo -e "${BLUE}Step 4: Creating initial commit...${NC}"

git add .
git commit -m "Initial commit: WhatsApp Gateway project setup

- Project structure
- Database schema
- Configuration files
- Documentation (README, QUICK_START, DEVELOPMENT)
- CI/CD workflows
- License and contributing guidelines"

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Initial commit created${NC}"
else
    echo -e "${RED}❌ Failed to create commit${NC}"
    exit 1
fi

# Step 5: Add remote and push
echo ""
echo -e "${BLUE}Step 5: Adding remote and pushing to GitHub...${NC}"

git branch -M main
git remote add origin "$repo_url"

echo ""
echo -e "${YELLOW}Attempting to push to: ${repo_url}${NC}"
echo -e "${YELLOW}You may be prompted for GitHub credentials${NC}"
echo ""

git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo -e "${GREEN}✅ Successfully pushed to GitHub!${NC}"
    echo ""
    echo -e "${GREEN}🎉 Repository is now available at:${NC}"
    echo -e "${BLUE}   https://github.com/${github_username}/${repo_name}${NC}"
else
    echo ""
    echo -e "${RED}❌ Failed to push to GitHub${NC}"
    echo ""
    echo -e "${YELLOW}Common issues:${NC}"
    echo "1. Repository doesn't exist on GitHub - create it first"
    echo "2. Authentication failed - check your credentials"
    echo "3. Network issues - check your connection"
    echo ""
    echo -e "${YELLOW}Manual push command:${NC}"
    echo "git push -u origin main"
    exit 1
fi

# Step 6: Create develop branch
echo ""
echo -e "${BLUE}Step 6: Creating develop branch...${NC}"

git checkout -b develop
git push -u origin develop

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Develop branch created${NC}"
else
    echo -e "${YELLOW}⚠️  Failed to create develop branch (not critical)${NC}"
fi

# Summary
echo ""
echo "======================================"
echo -e "${GREEN}✅ Repository Setup Complete!${NC}"
echo "======================================"
echo ""
echo "Next Steps:"
echo "1. Visit your repository: https://github.com/${github_username}/${repo_name}"
echo "2. Follow QUICK_START.md for local development setup"
echo "3. Configure GitHub Secrets for CI/CD:"
echo "   - FTP_SERVER"
echo "   - FTP_USERNAME"
echo "   - FTP_PASSWORD"
echo "   - SSH_HOST"
echo "   - SSH_USERNAME"
echo "   - SSH_PASSWORD"
echo ""
echo "Happy coding! 🚀"
