#!/bin/bash
if ! git remote get-url backup >/dev/null 2>&1; then
  git remote add backup https://codeberg.org/u0_a138/u0-a138-blog-backup.git
else
  echo "backup remote already exists"
fi

git add .
git commit -m "Site Update"
git push -u backup main
