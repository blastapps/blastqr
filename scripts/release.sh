#!/bin/sh
# Bumps the app and CLI versions, commits, tags and pushes a release.
#
#   scripts/release.sh 3.1.0 "Faster scanning on low-end cameras."
#
# Without the notes argument, git's editor opens for them. The notes become
# the tag message, which CI uses as the Linux release notes, and the F-Droid
# changelog.
set -e

version=$1
notes=$2

if ! echo "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$'; then
  echo "usage: scripts/release.sh X.Y.Z [notes]" >&2
  exit 1
fi

cd "$(git rev-parse --show-toplevel)"
tag="v$version"

if [ "$(git branch --show-current)" != main ]; then
  echo "Releases are made from main." >&2
  exit 1
fi
if [ -n "$(git status --porcelain)" ]; then
  echo "Commit or stash your changes first." >&2
  exit 1
fi
git fetch -q origin
if [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
  echo "main isn't in sync with origin/main." >&2
  exit 1
fi
if git rev-parse -q --verify "refs/tags/$tag" >/dev/null; then
  echo "Tag $tag already exists." >&2
  exit 1
fi

scripts/test.sh

current=$(sed -n 's/^version: *\([^+]*\)+\(.*\)/\1/p' pubspec.yaml)
build=$(sed -n 's/^version: *\([^+]*\)+\(.*\)/\2/p' pubspec.yaml)
newest=$(printf '%s\n%s\n' "$current" "$version" | sort -V | tail -1)
if [ "$version" = "$current" ] || [ "$newest" != "$version" ]; then
  echo "$version isn't newer than the current version $current." >&2
  exit 1
fi

# The build number is Android's versionCode, which must go up every release.
build=$((build + 1))
perl -pi -e "s/^version: .*/version: $version+$build/" pubspec.yaml
perl -pi -e "s/^version = \".*\"/version = \"$version\"/ if 1 .. /^\\[dependencies\\]/" cli/Cargo.toml
(cd cli && cargo update --workspace --offline -q)

# F-Droid looks up release notes by versionCode, which is build * 10 + ABI
# (2 for arm64-v8a, 3 for x86_64), so the notes are written for both.
changelogs=fastlane/metadata/android/en-US/changelogs
changelog="$changelogs/${build}2.txt"
if [ -n "$notes" ]; then
  printf '%s\n' "$notes" > "$changelog"
else
  : > "$changelog"
  $(git var GIT_EDITOR) "$changelog"
fi
if [ ! -s "$changelog" ]; then
  echo "Release notes are empty." >&2
  git checkout -q -- pubspec.yaml cli/Cargo.toml cli/Cargo.lock
  rm "$changelog"
  exit 1
fi
if [ "$(wc -c < "$changelog")" -gt 500 ]; then
  echo "Warning: F-Droid cuts release notes off after 500 characters." >&2
fi
cp "$changelog" "$changelogs/${build}3.txt"

git add pubspec.yaml cli/Cargo.toml cli/Cargo.lock "$changelog" "$changelogs/${build}3.txt"
git commit -q -m "Release $tag"
git tag -a "$tag" -F "$changelog"

git push -q origin main "$tag"

echo "Released $tag (build $build). Publish the GitHub draft once CI is done."
