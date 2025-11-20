# GitHub Collaborator Lister

A simple Bash script that lists all collaborators of a GitHub repository using the GitHub REST API.

---

## Features

- Lists all collaborators of a repository
- Uses GitHub API
- Secure token handling via environment variables

---

## Setup 
1. Create a GitHub Token
Go to:
GitHub → Settings → Developer settings → Personal access tokens
Enable at least:
repo (for private repos)
or public_repo (for public repos)
2. Set your token as an environment variable
`export GITHUB_TOKEN="your_github_token_here"`


## Run the script
`./script.sh <owner> <repo>`
