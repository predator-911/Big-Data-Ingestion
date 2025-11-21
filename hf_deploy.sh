#!/usr/bin/env bash
set -e

# Helper script to print step-by-step instructions for deploying this repo
# to a Hugging Face Space using the Docker runtime.
#
# This script does NOT perform any git or network operations itself. It only
# echoes the commands you may choose to run manually.

REMOTE_URL="${1:-https://huggingface.co/spaces/<USER>/<SPACE_NAME>.git}"
BRANCH_NAME="${2:-main}"

cat <<EOF
========================================================
Hugging Face Spaces (Docker) Deployment Helper
========================================================

1) In the Hugging Face web UI:
   - Create a new Space (type: "Docker").
   - Note the git remote URL (it will look like:
     https://huggingface.co/spaces/<USER>/<SPACE_NAME>.git).
   - Do NOT add any tokens into this repository or this script.

2) In your local terminal, from the project root directory:

   git init
   git add .
   git commit -m "Initial commit for Big Data Ingestion + Credit-Regulated API System"
   git branch -M ${BRANCH_NAME}
   git remote add origin ${REMOTE_URL}
   git push -u origin ${BRANCH_NAME}

3) In the Space settings:
   - Ensure the runtime is set to "Docker".
   - Configure the environment variables (POSTGRES_*, ADMIN_SECRET, etc.)
     in the HF Spaces UI.

This script did not run any git commands; it only printed them.
EOF


