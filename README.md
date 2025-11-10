# Development Project Templates

> Quick-start templates for creating new projects with best practices baked in

## What's This?

This is your personal project template system. Instead of starting from scratch every time, use these templates to create new projects in seconds with proper structure, gitignore, and GitHub integration.

## Available Templates

### 1. **node-project** 
Pure JavaScript/Node.js projects
- ES Modules setup
- Basic directory structure
- Ready for npm/bun

### 2. **typescript-project**
TypeScript projects with full tooling
- TypeScript 5+ configured
- tsx for fast development
- Type checking built in

## Quick Start

### Option A: Use the Script (Easiest)

```bash
cd ~/dev-templates
./create-project.sh my-awesome-project typescript
```

This will:
1. ✅ Copy the template
2. ✅ Initialize git
3. ✅ Make first commit
4. ✅ Create GitHub repo (optional)
5. ✅ Install dependencies (optional)

### Option B: Manual Copy

```bash
cp -r ~/dev-templates/node-project ~/projects/my-project
cd ~/projects/my-project
# Update project name in package.json and README
git init
git add .
git commit -m "Initial commit"
```

## What's Included in Each Template?

### Common Files (Both Templates)
- **README.md** - Project documentation template
- **.gitignore** - Comprehensive ignore rules for Node
- **Directory structure**:
  - `src/` - Source code
  - `tests/` - Test files
  - `docs/` - Documentation
  - `public/` - Static assets

### Node Template Specific
- **package.json** - Basic Node.js setup
- **src/index.js** - Entry point

### TypeScript Template Specific
- **package.json** - TypeScript dependencies included
- **tsconfig.json** - Modern TS config
- **src/index.ts** - Typed entry point

## Customizing Templates

Feel free to modify the templates in `~/dev-templates/` to match your preferences:
- Add your favorite libraries to package.json
- Include additional files (like .prettierrc, .eslintrc)
- Change directory structure
- Add starter components or utilities

## GitHub Integration

The create-project script automatically offers to:
- Create a GitHub repository
- Choose public or private
- Push your initial commit

Or create manually after project setup:
```bash
cd ~/projects/my-project
gh repo create my-project --source=. --private --push
```

## Best Practices

### Naming Projects
- Use **kebab-case**: `my-awesome-project` ✅
- Not camelCase: `myAwesomeProject` ❌
- Not snake_case: `my_awesome_project` ❌

### Commit Messages
- Clear and descriptive: "Add user authentication" ✅
- Not vague: "stuff" or "changes" ❌
- Use present tense: "Add" not "Added"

### When to Commit
- After completing a feature
- Before making major changes
- At the end of each work session
- When something works (even if incomplete)

## Quick Reference

```bash
# Create new project
~/dev-templates/create-project.sh project-name typescript

# Common git commands
git status              # See what changed
git add .               # Stage all changes
git commit -m "message" # Save snapshot
git push                # Upload to GitHub

# View GitHub repos
gh repo list            # List your repos
gh repo view            # View current repo

# Clone existing repo
gh repo clone owner/repo-name
```

## Troubleshooting

**Script won't run?**
```bash
chmod +x ~/dev-templates/create-project.sh
```

**Git not initialized?**
```bash
cd ~/projects/my-project
git init
```

**Can't push to GitHub?**
```bash
gh auth refresh -h github.com -s repo
```

## Examples

### Creating a Quick Node App
```bash
~/dev-templates/create-project.sh weather-app node
cd ~/projects/weather-app
npm install axios
# Start coding!
```

### Creating a TypeScript Project
```bash
~/dev-templates/create-project.sh analego-backend typescript
cd ~/projects/analego-backend
npm install express @types/express
# Start coding with full TypeScript support!
```

---

**Pro tip:** Alias the script for even faster project creation:
```bash
echo 'alias newproject="~/dev-templates/create-project.sh"' >> ~/.zshrc
source ~/.zshrc

# Then just:
newproject my-app typescript
```
