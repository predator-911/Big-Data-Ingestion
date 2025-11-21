#!/usr/bin/env bash
set -e

# Helper script to print step-by-step instructions for deploying this repo
# to GitHub.
#
# This script does NOT perform any git or network operations itself. It only
# echoes the commands you may choose to run manually.

REMOTE_URL="${1:-https://github.com/<USER>/<REPO_NAME>.git}"
BRANCH_NAME="${2:-main}"

cat <<EOF
========================================================
GitHub Deployment Helper
========================================================

1) In the GitHub web UI:
   - Create a new empty repository (without README or .gitignore),
     for example: <REPO_NAME>.
   - Note the git remote URL, e.g.:
     https://github.com/<USER>/<REPO_NAME>.git

2) In your local terminal, from the project root directory:

   git init
   git add .
   git commit -m "Initial commit for Big Data Ingestion + Credit-Regulated API System"
   git branch -M ${BRANCH_NAME}
   git remote add origin ${REMOTE_URL}
   git push -u origin ${BRANCH_NAME}

3) Optionally configure branch protection / CI settings in GitHub.

This script did not run any git commands; it only printed them.
EOF


