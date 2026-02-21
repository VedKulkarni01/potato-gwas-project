#!/bin/bash
# =============================================================================
# GitHub Repository Setup Script
# Potato GWAS Project - Vedant Kulkarni
# =============================================================================
#
# PREREQUISITES:
# 1. Install Git: https://git-scm.com/downloads
# 2. Create a GitHub account: https://github.com
# 3. Generate a Personal Access Token (PAT):
#    GitHub > Settings > Developer settings > Personal access tokens > Generate new token
#    (Select 'repo' scope)
#
# INSTRUCTIONS:
# Run these commands in your terminal from the project root directory.
# =============================================================================

echo "============================================"
echo "  Potato GWAS Project - GitHub Setup"
echo "============================================"

# Step 1: Configure Git (first time only)
# Replace with your actual name and email
git config --global user.name "Vedant Kulkarni"
git config --global user.email "your.email@northeastern.edu"

# Step 2: Initialize the repository
git init

# Step 3: Add all files
git add .

# Step 4: Create initial commit
git commit -m "Initial commit: Potato GWAS analysis pipeline

- BLUEs calculation with mixed-effects models (lme4)
- Population structure analysis: PCA, DAPC, STRUCTURE
- GWASpoly GWAS with 6 genetic models x 3 methods x 5 traits
- Interactive R Shiny dashboard for results exploration
- Complete documentation and methods summary"

# Step 5: Create the GitHub repository
# Option A: Using GitHub CLI (gh)
#   gh repo create potato-gwas-project --public --description "GWAS analysis for tetraploid potato traits using GWASpoly"
#
# Option B: Manually on GitHub.com
#   1. Go to https://github.com/new
#   2. Name: potato-gwas-project
#   3. Description: "Optimizing GWAS to map the genetic basis of complex traits in tetraploid potato"
#   4. Public repository
#   5. Do NOT initialize with README (we already have one)
#   6. Click "Create repository"

# Step 6: Connect local repo to GitHub and push
# Replace YOUR_USERNAME with your GitHub username
git remote add origin https://VedKulkarni01/potato-gwas-project.git
git branch -M main
git push -u origin main

echo ""
echo "============================================"
echo "  Done! Your project is now on GitHub."
echo "  URL: https://github.com/YOUR_USERNAME/potato-gwas-project"
echo "============================================"
echo ""
echo "NEXT STEPS:"
echo "  1. Add a project description and topics on GitHub"
echo "  2. Suggested topics: gwas, bioinformatics, potato, genomics, r-shiny, tetraploid"
echo "  3. Consider deploying the Shiny app on shinyapps.io (see below)"
echo ""
echo "TO DEPLOY SHINY APP ON SHINYAPPS.IO:"
echo "  1. Create account at https://www.shinyapps.io"
echo "  2. In R, run:"
echo "     install.packages('rsconnect')"
echo "     rsconnect::setAccountInfo(name='YOUR_ACCOUNT', token='...', secret='...')"
echo "     rsconnect::deployApp('R/app.R')"
echo ""
