#!/bin/sh
# Promote development to main, dropping development-only paths.
# Usage: scripts/release.sh 0.1.0
set -eu

version="${1:?usage: scripts/release.sh X.Y.Z}"
tag="v$version"

if [ -n "$(git status --porcelain)" ]; then
  echo "release: working tree is not clean" >&2
  exit 1
fi

if git rev-parse -q --verify "refs/tags/$tag" >/dev/null; then
  echo "release: tag $tag already exists" >&2
  exit 1
fi

exclude=$(git show development:.release-exclude | sed -e 's/#.*//' -e '/^[[:space:]]*$/d')

git checkout --quiet main

abort() {
  git merge --abort 2>/dev/null || git reset --quiet --merge
  git checkout --quiet development
  echo "release: aborted, main is unchanged" >&2
}
trap abort EXIT

# Conflicts on excluded paths are expected (deleted on main, changed on
# development) and are resolved below by removing them again.
git merge --no-ff --no-commit development >/dev/null 2>&1 || true

for path in $exclude; do
  git rm -r -q -f --ignore-unmatch -- "$path"
done

if [ -n "$(git diff --name-only --diff-filter=U)" ]; then
  echo "release: unresolved conflicts, fix them on main and commit by hand" >&2
  git diff --name-only --diff-filter=U >&2
  trap - EXIT
  exit 1
fi

git commit --quiet -m "release: $tag"
git tag -a "$tag" -m "$tag"
trap - EXIT
git checkout --quiet development

echo "release: $tag created on main. Push with: git push origin main $tag"
