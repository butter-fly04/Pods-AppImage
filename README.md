# Pods-AppImage

Unofficial AppImage of [Pods](https://github.com/marhkb/pods), a Podman desktop client,
made with [Anylinux-AppImages](https://github.com/pkgforge-dev/Anylinux-AppImages).

Builds x86_64 and aarch64 from the latest stable Pods tag. Downloads are on this
repository's **Releases** page.

## Build

Push to the `main` branch. You can also start it from
**Actions → Anylinux-AppImage → Run workflow**. It also rebuilds on a schedule.

## Run

```sh
chmod +x Pods-*.AppImage
./Pods-*.AppImage
```

Pods needs Podman on your system. For local containers, enable its user socket:

```sh
systemctl --user enable --now podman.socket
```

## Debugging

```sh
APPIMAGE_DEBUG=1 ./Pods-*.AppImage
```
