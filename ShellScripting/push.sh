#!/bin/bash

echo "Pushing changes to GitHub..."

git add .
git commit -m "update project"
git push

echo "Push complete ✔"
