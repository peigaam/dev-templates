# GitHub Workflow Cheatsheet

## Creating a New Project (The Easy Way)

```bash
cd ~/dev-templates
./create-project.sh my-project-name typescript
# Follow the prompts - it does everything!
```

## Daily Git Workflow

```bash
# 1. Check what changed
git status

# 2. Stage changes
git add .                    # Stage everything
git add src/file.js          # Stage specific file

# 3. Commit with message
git commit -m "Add login feature"

# 4. Push to GitHub
git push
```

## GitHub CLI Quick Commands

```bash
# View your repos
gh repo list

# Create new repo manually
gh repo create my-repo --private

# Clone a repo
gh repo clone username/repo-name

# View repo in browser
gh repo view --web
```

## Common Scenarios

### Scenario: Starting a brand new project
```bash
~/dev-templates/create-project.sh cool-app node
cd ~/projects/cool-app
# Start coding!
```

### Scenario: Made changes, want to save
```bash
git add .
git commit -m "Describe what you did"
git push
```

### Scenario: Want to work on existing GitHub repo
```bash
gh repo clone username/repo-name
cd repo-name
# Make changes, then commit and push
```

### Scenario: Need to undo last commit
```bash
git reset --soft HEAD~1    # Undo commit, keep changes
git reset --hard HEAD~1    # Undo commit, discard changes
```

### Scenario: See what I changed
```bash
git diff                   # Show unstaged changes
git log --oneline          # Show commit history
```

### Scenario: Made a mistake, want to start over
```bash
git checkout .             # Discard all changes
```

## File Organization

```
~/projects/              # All your projects live here
  ├── analego-app/
  ├── voice-command/
  └── film-budget-tool/

~/dev-templates/         # Template system
  ├── node-project/      # JavaScript template
  ├── typescript-project/ # TypeScript template
  └── create-project.sh  # Magic script
```

## .gitignore Essentials

Already included in templates, but remember:
- node_modules/ (never commit dependencies)
- .env (never commit secrets/API keys)
- .DS_Store (Mac system files)
- dist/ or build/ (generated files)

## Pro Tips

1. **Commit often** - Small, frequent commits are better than giant ones
2. **Clear messages** - Future you will thank present you
3. **Pull before push** - If working with others: `git pull` first
4. **Branch for experiments** - Keep main branch stable
