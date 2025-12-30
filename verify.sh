#!/bin/bash
# PixelTruth Project Verification Script

echo "🔍 PixelTruth Project Verification"
echo "==================================="
echo ""

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

errors=0
warnings=0

check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} $1"
    else
        echo -e "${RED}✗${NC} $1"
        errors=$((errors+1))
    fi
}

check_dir() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✓${NC} $1/"
    else
        echo -e "${RED}✗${NC} $1/"
        errors=$((errors+1))
    fi
}

# Frontend Files
echo "📁 Frontend Files:"
check_dir "frontend"
check_dir "frontend/src"
check_dir "frontend/src/components"
check_dir "frontend/src/pages"
check_dir "frontend/src/utils"
check_dir "frontend/src/styles"
check_file "frontend/package.json"
check_file "frontend/vite.config.js"
check_file "frontend/tailwind.config.js"
check_file "frontend/postcss.config.js"
check_file "frontend/index.html"
check_file "frontend/Dockerfile"
check_file "frontend/.env"
check_file "frontend/.env.example"

echo ""
echo "📄 Frontend Components:"
check_file "frontend/src/App.jsx"
check_file "frontend/src/main.jsx"
check_file "frontend/src/components/Navigation.jsx"
check_file "frontend/src/components/Footer.jsx"
check_file "frontend/src/components/ImageUploader.jsx"
check_file "frontend/src/components/ParticlesBackground.jsx"
check_file "frontend/src/pages/Home.jsx"
check_file "frontend/src/pages/Detector.jsx"
check_file "frontend/src/pages/HowItWorks.jsx"
check_file "frontend/src/utils/api.js"
check_file "frontend/src/styles/globals.css"
check_file "frontend/src/styles/animations.css"

# Backend Files
echo ""
echo "🐍 Backend Files:"
check_dir "backend"
check_file "backend/app.py"
check_file "backend/requirements.txt"
check_file "backend/Dockerfile"
check_file "backend/.env"
check_file "backend/.env.example"
check_dir "backend/uploads"

# Root Configuration Files
echo ""
echo "⚙️ Configuration Files:"
check_file "docker-compose.yml"
check_file "nginx.conf"
check_file "package.json"
check_file ".gitignore"
check_file ".github/workflows/deploy.yml"
check_file "deploy.sh"

# Documentation Files
echo ""
echo "📚 Documentation:"
check_file "README.md"
check_file "PROJECT_SUMMARY.md"
check_file "QUICKSTART.md"
check_file "DEPLOYMENT.md"
check_file "DEVELOPMENT.md"
check_file "PRODUCTION.md"
check_file "frontend/README.md"
check_file "backend/README.md"

echo ""
echo "==================================="
echo "Verification Results:"
echo ""

if [ $errors -eq 0 ]; then
    echo -e "${GREEN}✓ All files present!${NC}"
    echo ""
    echo "📊 Statistics:"
    echo "  - Frontend Pages: 3 (Home, Detector, HowItWorks)"
    echo "  - Frontend Components: 4 (Navigation, Footer, ImageUploader, ParticlesBackground)"
    echo "  - Backend Endpoints: 3 (health, analyze, info)"
    echo "  - Configuration Files: 4 (Docker, Nginx, Vite, Tailwind)"
    echo "  - Documentation Files: 8"
    echo ""
    echo "🚀 Ready to Deploy!"
else
    echo -e "${RED}✗ Found $errors missing files${NC}"
    echo ""
    echo "Please create missing files before deployment."
fi

echo ""
echo "📦 Next Steps:"
echo "  1. Run: cd frontend && npm install"
echo "  2. Run: cd ../backend && pip install -r requirements.txt"
echo "  3. Run: npm run dev (from PixelTruth root)"
echo ""
echo "Or use Docker:"
echo "  1. Run: docker-compose up --build"
echo "  2. Open: http://localhost"
echo ""
echo "==================================="
