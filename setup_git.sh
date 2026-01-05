#!/bin/bash

# Git Setup Script for Django + React Auth Project
# This script helps set up git properly and check repository size

set -e

echo "🔍 Checking repository status..."
echo ""

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if .git exists
if [ -d ".git" ]; then
    echo -e "${YELLOW}⚠️  Git repository already initialized${NC}"
    echo ""
    echo "Checking what's being tracked..."
    git status
else
    echo -e "${BLUE}📦 Initializing git repository...${NC}"
    git init
    echo -e "${GREEN}✓ Git initialized${NC}"
    echo ""
fi

# Check .gitignore
echo -e "${BLUE}📋 Checking .gitignore...${NC}"
if [ ! -f ".gitignore" ]; then
    echo -e "${YELLOW}⚠️  .gitignore not found!${NC}"
    exit 1
fi

# Check for common large files/directories
echo ""
echo -e "${BLUE}🔍 Checking for large files/directories...${NC}"

if [ -d "frontend/node_modules" ]; then
    SIZE=$(du -sh frontend/node_modules 2>/dev/null | cut -f1)
    echo -e "${YELLOW}⚠️  node_modules found (${SIZE}) - Should be in .gitignore${NC}"
else
    echo -e "${GREEN}✓ node_modules not found (good)${NC}"
fi

if [ -d "venv" ] || [ -d "venv1" ]; then
    echo -e "${YELLOW}⚠️  Virtual environment found - Should be in .gitignore${NC}"
else
    echo -e "${GREEN}✓ Virtual environment not found (good)${NC}"
fi

if [ -f "backend/db.sqlite3" ]; then
    SIZE=$(du -h backend/db.sqlite3 2>/dev/null | cut -f1)
    echo -e "${YELLOW}⚠️  db.sqlite3 found (${SIZE}) - Should be in .gitignore${NC}"
else
    echo -e "${GREEN}✓ db.sqlite3 not found (good)${NC}"
fi

# Check project size (excluding git-ignored files)
echo ""
echo -e "${BLUE}📊 Calculating project size (excluding git-ignored files)...${NC}"

# Get all files that would be tracked
if [ -d ".git" ]; then
    TRACKED_SIZE=$(git ls-files | xargs du -ch 2>/dev/null | tail -1 | cut -f1)
    TRACKED_COUNT=$(git ls-files 2>/dev/null | wc -l)
    echo -e "${GREEN}Files that would be tracked: ${TRACKED_COUNT} files${NC}"
    echo -e "${GREEN}Total size: ${TRACKED_SIZE}${NC}"
else
    # Estimate size using find (excluding common ignored patterns)
    ESTIMATED=$(find . -type f \
        ! -path "*/node_modules/*" \
        ! -path "*/venv*/*" \
        ! -path "*/__pycache__/*" \
        ! -path "*/.git/*" \
        ! -name "*.sqlite3" \
        ! -name "*.pyc" \
        ! -name ".DS_Store" \
        2>/dev/null | xargs du -ch 2>/dev/null | tail -1 | cut -f1)
    echo -e "${GREEN}Estimated size (excluding ignored files): ${ESTIMATED}${NC}"
fi

echo ""
echo -e "${BLUE}📝 Next steps:${NC}"
echo ""
echo "1. Review the files that will be committed:"
echo "   git status"
echo ""
echo "2. Add files (respecting .gitignore):"
echo "   git add ."
echo ""
echo "3. Commit:"
echo "   git commit -m 'Initial commit: Django + React authentication app'"
echo ""
echo "4. Create repository on GitHub, then:"
echo "   git remote add origin https://github.com/YOUR_USERNAME/django-auth.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo -e "${GREEN}✅ Setup check complete!${NC}"
echo ""

