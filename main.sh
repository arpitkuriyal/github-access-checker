#!/bin/bash


###########################
#
# This program list all the collaborators and admins of the repo.
#
# Author: Arpit Kuriyal
#
#
###########################

API_URL="https://api.github.com"

# Get values from command line
OWNER=$1
REPO=$2

# Read token from environment
TOKEN=$GITHUB_TOKEN

# Validate inputs. here we use -z to check that if value if empty or not if empty exit
if [ -z "$OWNER" ] || [ -z "$REPO" ]; then
  echo "Usage: $0 <owner> <repo>"
  exit 1
fi

if [ -z "$TOKEN" ]; then
  echo "Error: Please set your GitHub token:"
  echo "export GITHUB_TOKEN=your_token_here"
  exit 1
fi

echo "Fetching collaborators for $OWNER/$REPO"

curl -s \
  -H "Accept: application/vnd.github+json" \
  -H "Authorization: Bearer $TOKEN" \
  $API_URL/repos/$OWNER/$REPO/collaborators \
| jq -r '.[].login'

