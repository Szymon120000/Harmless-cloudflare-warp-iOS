# Harmless Cloudflare WARP CLI for rootless iOS

A small shell command for NewTerm and other terminal apps on rootless iOS 16 jailbreaks.

## Commands

```sh
warp on
warp off
warp rotate
warp status
warp help
```

## Requirements

- Rootless jailbreak with the standard `/var/jb` prefix
- iOS 16.x
- Cloudflare's official 1.1.1.1 app installed
- WARP mode configured and its VPN profile approved in iOS Settings

## Install

Open NewTerm and enter a root shell, then run:

```sh
su
curl -fsSL https://raw.githubusercontent.com/Szymon120000/Harmless-cloudflare-warp-iOS/main/install.sh | sh
```

The installer places the command at `/var/jb/usr/bin/warp`, the standard rootless executable path. It intentionally refuses to install on a rootful jailbreak.

## Usage

```sh
warp on
warp off
warp rotate
warp status
```

## iOS limitation

This tool asks the operating system's `scutil --nc` interface to control an existing VPN profile. Availability and profile visibility differ across iOS builds and jailbreak environments. If `scutil --nc` is unavailable, the command reports that it cannot control the profile; it does not pretend the operation succeeded.

If automatic profile detection fails, inspect profiles (if supported) with `scutil --nc list`, then provide the profile UUID:

```sh
WARP_SERVICE_UUID="YOUR-PROFILE-UUID" warp status
```

A reconnect does not guarantee a different public exit IP. Cloudflare does not promise IP rotation on each reconnect.

## Uninstall

```sh
su
curl -fsSL https://raw.githubusercontent.com/Szymon120000/Harmless-cloudflare-warp-iOS/main/uninstall.sh | sh
```

The scripts only install/remove this project's command and request connect/disconnect for the selected VPN profile. They do not change DNS settings or modify system networking files.

## License

MIT
