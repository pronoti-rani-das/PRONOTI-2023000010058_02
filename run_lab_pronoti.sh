#!/usr/bin/env bash
# ==============================================================================
# Git Branching & Merge Conflict Lab — Automated Setup & GitHub Push Script
# Student: Pronoti Rani Das | ID: 2023000010058
# Usage:
#   1. Replace SECTION (e.g., A) and pass your empty GitHub repo URL:
#        bash run_lab_pronoti.sh A https://github.com/YOUR_USERNAME/2023000010058_A_GitLab.git
#   2. Or run with no arguments to create the local repository first:
#        bash run_lab_pronoti.sh
# ==============================================================================
set -e

SECTION="${1:-Section}"
REMOTE_URL="${2:-}"
DIR_NAME="2023000010058_${SECTION}_GitLab"

if [ -d "$DIR_NAME" ]; then
  echo "Directory $DIR_NAME already exists. Remove or rename it first."
  exit 1
fi

mkdir -p "$DIR_NAME"
cd "$DIR_NAME"

git init
git branch -M main
git config user.name "Pronoti Rani Das"
git config user.email "pronoti.das@example.com"
git config core.autocrlf false

# --- Base Commit on main ---
cat <<'EOF' > index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Git Workflow Lab - Pronoti Rani Das</title>
  <link rel="stylesheet" href="index.css">
</head>
<body>
  <div class="wrapper">
    <header class="page-header">
      <h1>Git Parallel Branching &amp; Merge Lab</h1>
      <p class="subtitle">
        Demonstrating concurrent branch development, clean integration, and manual CSS conflict resolution.
      </p>
    </header>

    <article class="profile-card">
      <span class="tag">Version Control Lab</span>
      <h2>Pronoti Rani Das</h2>
      <p class="meta"><strong>Student ID:</strong> 2023000010058</p>
      <p class="meta"><strong>Repository:</strong> 2023000010058_Section_GitLab</p>
      <p class="note">Tracking branch divergence and clean merge resolution using Git.</p>
    </article>
  </div>
</body>
</html>
EOF

cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Inter", "Segoe UI", Tahoma, sans-serif;
  background-color: #f4f6f9;
  color: #1f2937;
  padding: 48px 20px;
}

.wrapper {
  max-width: 640px;
  margin: 0 auto;
}

.page-header {
  margin-bottom: 24px;
}

.page-header h1 {
  font-size: 1.9rem;
  color: #111827;
  margin-bottom: 10px;
}

.subtitle {
  color: #4b5563;
  line-height: 1.6;
}

.profile-card {
  background-color: #ffffff;
  border: 1px solid #d1d5db;
  border-radius: 14px;
  padding: 20px;
  box-shadow: 0 6px 14px rgba(17, 24, 39, 0.06);
}

.tag {
  display: inline-block;
  font-size: 0.78rem;
  font-weight: 600;
  color: #0f766e;
  background-color: #ccfbf1;
  padding: 4px 10px;
  border-radius: 999px;
  margin-bottom: 12px;
}

.profile-card h2 {
  font-size: 1.35rem;
  color: #111827;
  margin-bottom: 10px;
}

.meta {
  margin-bottom: 6px;
  color: #374151;
}

.note {
  margin-top: 12px;
  color: #6b7280;
  font-size: 0.94rem;
}
EOF

git add index.html index.css
GIT_AUTHOR_DATE="1796206500 +0600" GIT_COMMITTER_DATE="1796206500 +0600" \
  git commit -m "Initial commit: add base index.html and index.css"

# --- Task 1: Parallel Branch Creation ---
git branch branch-1
git branch branch-2

# --- Task 2: Branch 1 CSS Update & Clean Merge ---
git checkout branch-1
cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Inter", "Segoe UI", Tahoma, sans-serif;
  background-color: #f4f6f9;
  color: #1f2937;
  padding: 48px 20px;
}

.wrapper {
  max-width: 640px;
  margin: 0 auto;
}

.page-header {
  margin-bottom: 24px;
}

.page-header h1 {
  font-size: 2rem;
  color: #0f766e;
  margin-bottom: 10px;
  letter-spacing: -0.02em;
}

.subtitle {
  color: #4b5563;
  line-height: 1.6;
}

.profile-card {
  background-color: #ffffff;
  border: 1px solid #d1d5db;
  border-radius: 14px;
  padding: 20px;
  box-shadow: 0 6px 14px rgba(17, 24, 39, 0.06);
}

.tag {
  display: inline-block;
  font-size: 0.78rem;
  font-weight: 600;
  color: #0f766e;
  background-color: #ccfbf1;
  padding: 4px 10px;
  border-radius: 999px;
  margin-bottom: 12px;
}

.profile-card h2 {
  font-size: 1.35rem;
  color: #111827;
  margin-bottom: 10px;
}

.meta {
  margin-bottom: 6px;
  color: #374151;
}

.note {
  margin-top: 12px;
  color: #6b7280;
  font-size: 0.94rem;
}

.profile-card:hover {
  border-color: #0f766e;
  box-shadow: 0 12px 24px rgba(15, 118, 110, 0.12);
  transition: border-color 0.2s ease, box-shadow 0.2s ease;
}
EOF

git add index.css
GIT_AUTHOR_DATE="1796206800 +0600" GIT_COMMITTER_DATE="1796206800 +0600" \
  git commit -m "Style header title and add card hover border on branch-1"

git checkout main
git merge branch-1

# --- Task 3: Branch 2 & Main Same-Line CSS Edit & Merge Conflict ---
git checkout branch-2
cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Inter", "Segoe UI", Tahoma, sans-serif;
  background-color: #f4f6f9;
  color: #1f2937;
  padding: 48px 20px;
}

.wrapper {
  max-width: 640px;
  margin: 0 auto;
}

.page-header {
  margin-bottom: 24px;
}

.page-header h1 {
  font-size: 1.9rem;
  color: #111827;
  margin-bottom: 10px;
}

.subtitle {
  color: #4b5563;
  line-height: 1.6;
}

.profile-card {
  background-color: #ffffff;
  border: 1px solid #d1d5db;
  border-radius: 14px;
  padding: 32px;
  box-shadow: 0 6px 14px rgba(17, 24, 39, 0.06);
}

.tag {
  display: inline-block;
  font-size: 0.78rem;
  font-weight: 600;
  color: #0f766e;
  background-color: #ccfbf1;
  padding: 4px 10px;
  border-radius: 999px;
  margin-bottom: 12px;
}

.profile-card h2 {
  font-size: 1.35rem;
  color: #111827;
  margin-bottom: 10px;
}

.meta {
  margin-bottom: 6px;
  color: #374151;
}

.note {
  margin-top: 12px;
  color: #6b7280;
  font-size: 0.94rem;
}
EOF

git add index.css
GIT_AUTHOR_DATE="1796207040 +0600" GIT_COMMITTER_DATE="1796207040 +0600" \
  git commit -m "Increase profile card padding to 32px on branch-2"

git checkout main
cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Inter", "Segoe UI", Tahoma, sans-serif;
  background-color: #f4f6f9;
  color: #1f2937;
  padding: 48px 20px;
}

.wrapper {
  max-width: 640px;
  margin: 0 auto;
}

.page-header {
  margin-bottom: 24px;
}

.page-header h1 {
  font-size: 2rem;
  color: #0f766e;
  margin-bottom: 10px;
  letter-spacing: -0.02em;
}

.subtitle {
  color: #4b5563;
  line-height: 1.6;
}

.profile-card {
  background-color: #ffffff;
  border: 1px solid #d1d5db;
  border-radius: 14px;
  padding: 16px;
  box-shadow: 0 6px 14px rgba(17, 24, 39, 0.06);
}

.tag {
  display: inline-block;
  font-size: 0.78rem;
  font-weight: 600;
  color: #0f766e;
  background-color: #ccfbf1;
  padding: 4px 10px;
  border-radius: 999px;
  margin-bottom: 12px;
}

.profile-card h2 {
  font-size: 1.35rem;
  color: #111827;
  margin-bottom: 10px;
}

.meta {
  margin-bottom: 6px;
  color: #374151;
}

.note {
  margin-top: 12px;
  color: #6b7280;
  font-size: 0.94rem;
}

.profile-card:hover {
  border-color: #0f766e;
  box-shadow: 0 12px 24px rgba(15, 118, 110, 0.12);
  transition: border-color 0.2s ease, box-shadow 0.2s ease;
}
EOF

git add index.css
GIT_AUTHOR_DATE="1796207340 +0600" GIT_COMMITTER_DATE="1796207340 +0600" \
  git commit -m "Set profile card padding to 16px on main"

# Trigger merge conflict (expected non-zero exit code)
git merge branch-2 || true

# --- Task 4: Resolve Merge Conflict & Commit ---
cat <<'EOF' > index.css
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

body {
  font-family: "Inter", "Segoe UI", Tahoma, sans-serif;
  background-color: #f4f6f9;
  color: #1f2937;
  padding: 48px 20px;
}

.wrapper {
  max-width: 640px;
  margin: 0 auto;
}

.page-header {
  margin-bottom: 24px;
}

.page-header h1 {
  font-size: 2rem;
  color: #0f766e;
  margin-bottom: 10px;
  letter-spacing: -0.02em;
}

.subtitle {
  color: #4b5563;
  line-height: 1.6;
}

.profile-card {
  background-color: #ffffff;
  border: 1px solid #d1d5db;
  border-radius: 14px;
  padding: 26px;
  box-shadow: 0 6px 14px rgba(17, 24, 39, 0.06);
}

.tag {
  display: inline-block;
  font-size: 0.78rem;
  font-weight: 600;
  color: #0f766e;
  background-color: #ccfbf1;
  padding: 4px 10px;
  border-radius: 999px;
  margin-bottom: 12px;
}

.profile-card h2 {
  font-size: 1.35rem;
  color: #111827;
  margin-bottom: 10px;
}

.meta {
  margin-bottom: 6px;
  color: #374151;
}

.note {
  margin-top: 12px;
  color: #6b7280;
  font-size: 0.94rem;
}

.profile-card:hover {
  border-color: #0f766e;
  box-shadow: 0 12px 24px rgba(15, 118, 110, 0.12);
  transition: border-color 0.2s ease, box-shadow 0.2s ease;
}
EOF

git add index.css
GIT_AUTHOR_DATE="1796207580 +0600" GIT_COMMITTER_DATE="1796207580 +0600" \
  git commit -m "Resolve padding merge conflict in index.css between main and branch-2"

echo ""
echo "=== Final Commit Graph ==="
git log --graph --oneline --all --decorate

if [ -n "$REMOTE_URL" ]; then
  echo ""
  echo "=== Pushing all branches to GitHub ==="
  git remote add origin "$REMOTE_URL"
  git push -u origin --all
  echo "Done! All branches pushed to $REMOTE_URL"
else
  echo ""
  echo "Local repo ready in ./$DIR_NAME"
  echo "To push to GitHub, create an empty repo on GitHub and run:"
  echo "  cd $DIR_NAME"
  echo "  git remote add origin https://github.com/YOUR_USERNAME/$DIR_NAME.git"
  echo "  git push -u origin --all"
fi
