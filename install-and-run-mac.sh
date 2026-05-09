#!/bin/bash

# Hospital Archive System - macOS/Linux Installer
clear

echo "=========================================="
echo "  Hospital Archive System - Installer"
echo "=========================================="
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo -e "${YELLOW}[!] Node.js not found. Installing...${NC}"
    echo ""
    
    # Detect OS
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        if ! command -v brew &> /dev/null; then
            echo -e "${YELLOW}[*] Installing Homebrew...${NC}"
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        fi
        echo -e "${YELLOW}[*] Installing Node.js via Homebrew...${NC}"
        brew install node
    else
        # Linux
        if command -v apt-get &> /dev/null; then
            # Ubuntu/Debian
            echo -e "${YELLOW}[*] Installing Node.js via apt...${NC}"
            curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
            sudo apt-get install -y nodejs
        elif command -v yum &> /dev/null; then
            # CentOS/RHEL/Fedora
            echo -e "${YELLOW}[*] Installing Node.js via yum...${NC}"
            curl -fsSL https://rpm.nodesource.com/setup_20.x | sudo bash -
            sudo yum install -y nodejs
        else
            echo -e "${RED}[!] Unsupported Linux distribution${NC}"
            echo "Please install Node.js manually from https://nodejs.org/"
            exit 1
        fi
    fi
    
    echo -e "${GREEN}[+] Node.js installed!${NC}"
    echo ""
fi

echo -e "${GREEN}[*] Node.js version:${NC}"
node --version
echo ""

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo -e "${YELLOW}[*] Installing dependencies... This may take 5-10 minutes${NC}"
    echo -e "${YELLOW}[*] Please wait...${NC}"
    echo ""
    npm install
    
    if [ $? -ne 0 ]; then
        echo -e "${YELLOW}[!] Retrying with different settings...${NC}"
        npm install --legacy-peer-deps
    fi
    
    echo ""
    echo -e "${GREEN}[+] Dependencies installed!${NC}"
    echo ""
fi

# Start the application
echo -e "${GREEN}[*] Starting Hospital Archive System...${NC}"
echo ""
echo "=========================================="
echo "  Opening in your browser..."
echo "  URL: http://localhost:5173"
echo "=========================================="
echo ""

# Open browser
if [[ "$OSTYPE" == "darwin"* ]]; then
    open http://localhost:5173
else
    xdg-open http://localhost:5173 &> /dev/null || sensible-browser http://localhost:5173 &> /dev/null || echo "Please open: http://localhost:5173"
fi

# Start server
npm run dev

echo ""
read -p "Press Enter to exit..."
