#!/bin/sh

set -eu

ARCH=$(uname -m)

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm \
	adwaita-icon-theme \
	blueprint-compiler \
	desktop-file-utils \
	glib2-devel        \
	gtk4               \
	gtksourceview5     \
	libadwaita         \
	meson              \
	rust               \
	vte4

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

# Comment this out if you need an AUR package
#make-aur-package PACKAGENAME

# If the application needs to be manually built that has to be done down here
echo "Building Pods..."
echo "---------------------------------------------------------------"
REPO=https://github.com/marhkb/pods.git
# Latest stable tag. To pin a version, replace this with for example: TAG=v3.3.0
TAG=$(git ls-remote --tags --refs --sort=-v:refname "$REPO" \
	| awk -F'/' '$NF ~ /^v[0-9]+\.[0-9]+\.[0-9]+$/ {print $NF; exit}')

git clone --branch "$TAG" --depth 1 "$REPO" ./pods
(
	cd ./pods
	meson setup build --prefix=/usr --buildtype=release
	meson compile -C build
	meson install -C build
)

echo "${TAG#v}" > ~/version
