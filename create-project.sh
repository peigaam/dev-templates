#!/bin/bash

# Quick Project Creator
# Usage: ./create-project.sh project-name [node|typescript]

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check arguments
if [ $# -lt 1 ]; then
    echo -e "${RED}Usage: ./create-project.sh project-name [node|typescript]${NC}"
    exit 1
fi

PROJECT_NAME=$1
TEMPLATE=${2:-node}  # Default to node template

# Validate template choice
if [ "$TEMPLATE" != "node" ] && [ "$TEMPLATE" != "typescript" ]; then
    echo -e "${RED}Template must be 'node' or 'typescript'${NC}"
    exit 1
fi

TEMPLATE_DIR="$HOME/dev-templates/${TEMPLATE}-project"
PROJECT_DIR="$HOME/projects/$PROJECT_NAME"

echo -e "${BLUE}🚀 Creating new $TEMPLATE project: $PROJECT_NAME${NC}"

# Check if project directory already exists
if [ -d "$PROJECT_DIR" ]; then
    echo -e "${RED}❌ Project directory already exists: $PROJECT_DIR${NC}"
    exit 1
fi

# Create projects directory if it doesn't exist
mkdir -p "$HOME/projects"

# Copy template
echo -e "${BLUE}📋 Copying template...${NC}"
cp -r "$TEMPLATE_DIR" "$PROJECT_DIR"

# Navigate to project
cd "$PROJECT_DIR"

# Update package.json with project name
echo -e "${BLUE}📝 Updating project name...${NC}"
if [ -f "package.json" ]; then
    sed -i '' "s/\"name\": \"project-name\"/\"name\": \"$PROJECT_NAME\"/" package.json
fi

# Update README with project name
if [ -f "README.md" ]; then
    sed -i '' "s/# Project Name/# $PROJECT_NAME/" README.md
fi

# Initialize git
echo -e "${BLUE}🔧 Initializing git...${NC}"
git init
git add .
git commit -m "Initial commit from template"

# Ask if user wants to create GitHub repo
echo -e "${BLUE}📦 Create GitHub repository?${NC}"
read -p "Create repo on GitHub? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${BLUE}Creating GitHub repo...${NC}"
    
    # Ask for public or private
    read -p "Make repo public or private? (public/private): " VISIBILITY
    
    if [ "$VISIBILITY" = "public" ]; then
        ~/bin/gh repo create "$PROJECT_NAME" --source=. --public --push
    else
        ~/bin/gh repo create "$PROJECT_NAME" --source=. --private --push
    fi
    
    echo -e "${GREEN}✅ GitHub repo created and pushed!${NC}"
else
    echo -e "${BLUE}Skipping GitHub repo creation${NC}"
fi

# Install dependencies if package.json exists
if [ -f "package.json" ]; then
    echo -e "${BLUE}📦 Install dependencies now?${NC}"
    read -p "Run npm install? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        npm install
    fi
fi

echo -e "${GREEN}✅ Project created successfully!${NC}"
echo -e "${BLUE}📂 Location: $PROJECT_DIR${NC}"
echo -e "${BLUE}💡 Next: cd ~/projects/$PROJECT_NAME${NC}"
