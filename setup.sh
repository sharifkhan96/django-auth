#!/bin/bash

# Django + React Auth Setup Script for Ubuntu
# This script sets up the virtual environment and installs dependencies

set -e  # Exit on error

echo "🚀 Setting up Django + React Authentication Project..."
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install it first."
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install it first."
    echo "   Install with: sudo apt update && sudo apt install nodejs npm"
    exit 1
fi

echo -e "${BLUE}📦 Step 1: Setting up Python virtual environment...${NC}"
if [ ! -d "venv" ]; then
    python3 -m venv venv
    echo -e "${GREEN}✓ Virtual environment created${NC}"
else
    echo -e "${GREEN}✓ Virtual environment already exists${NC}"
fi

echo ""
echo -e "${BLUE}📦 Step 2: Activating virtual environment and installing Python packages...${NC}"
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
echo -e "${GREEN}✓ Python packages installed${NC}"

echo ""
echo -e "${BLUE}📦 Step 3: Setting up Django backend...${NC}"
cd backend
python manage.py migrate
echo -e "${GREEN}✓ Django migrations completed${NC}"
cd ..

echo ""
echo -e "${BLUE}📦 Step 4: Installing React dependencies...${NC}"
cd frontend
npm install
echo -e "${GREEN}✓ Node packages installed${NC}"
cd ..

echo ""
echo -e "${GREEN}✅ Setup completed successfully!${NC}"
echo ""
echo "To run the application:"
echo ""
echo "Terminal 1 - Backend:"
echo "  1. source venv/bin/activate"
echo "  2. cd backend"
echo "  3. python manage.py runserver"
echo ""
echo "Terminal 2 - Frontend:"
echo "  1. cd frontend"
echo "  2. npm start"
echo ""
echo "Then open http://localhost:3000 in your browser"
echo ""

