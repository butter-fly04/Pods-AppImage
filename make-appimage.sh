#!/bin/sh

set -eu

ARCH=$(uname -m)
export ARCH
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/scalable/apps/com.github.marhkb.Pods.svg
export DESKTOP=/usr/share/applications/com.github.marhkb.Pods.desktop

# Deploy dependencies
quick-sharun \
	/usr/bin/pods                             \
	/usr/share/pods                           \
	/usr/share/icons/com.github.marhkb.Pods   \
	/usr/share/icons/Adwaita

# Additional changes can be done in between here

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Test the app for 12 seconds, if the test fails due to the app
# having issues running in the CI use --simple-test instead
quick-sharun --test ./dist/*.AppImage
