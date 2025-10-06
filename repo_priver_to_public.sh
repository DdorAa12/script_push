#!/bin/bash

USERNAME="DdorAa12"    
BASE_DIR="repos_backup" #
cd "$BASE_DIR" || { echo "Dossier $BASE_DIR introuvable"; exit 1; }

for repo in */; do
  repo_name=$(basename "$repo")
  echo "🚀 Traitement du dossier : $repo_name"

  cd "$repo_name" || continue

  if [ ! -d ".git" ]; then
    git init
    git add .
    git commit -m "Initial commit"
  fi

  BRANCH=$(git symbolic-ref --short HEAD 2>/dev/null || echo "main")

  gh repo create "$USERNAME/$repo_name" --public --confirm || true

  git remote remove origin 2>/dev/null || true
  git remote add origin "git@github.com:$USERNAME/$repo_name.git"


  # Pousser vers GitHub
  git push -u origin "$BRANCH" || git push -u origin master

  echo "✅ $repo_name poussé avec succès !"
  cd ..
done

echo "Tous les dépôts ont été créés et poussés sur GitHub !"
