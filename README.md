# Harmless Cloudflare WARP CLI for jailbroken iOS

A small shell command for NewTerm and other terminal apps on jailbroken iOS 16.

## Commands

```sh
warp on
warp off
warp rotate
warp status
warp help
```

## Requirements

- Jailbroken iPhone/iPad running iOS 16.x
- Cloudflare's official 1.1.1.1: Faster Internet app installed
- WARP mode configured and its VPN profile approved in iOS Settings

## Install

```sh
su
curl -fsSL https://raw.githubusercontent.com/Szymon120000/Harmless-cloudflare-warp-iOS/main/install.sh | sh
```

Run the installer from a root shell. It detects a rootless jailbreak prefix (`/var/jb`) when present.

Then run `warp status`.

## iOS limitation

This tool only asks the operating system's `scutil --nc` interface to control an existing VPN profile. Availability and profile visibility differ across iOS builds and jailbreak environments. If `scutil --nc` is unavailable, the command reports that it cannot control the profile; it does not pretend the operation succeeded.

If automatic detection fails, inspect profiles (if supported) with `scutil --nc list`, then provide the profile UUID:

```sh
WARP_SERVICE_UUID="YOUR-PROFILE-UUID" warp status
```

A reconnect does not guarantee a different public exit IP. Cloudflare does not promise IP rotation on each reconnect.

## Uninstall

```sh
curl -fsSL https://raw.githubusercontent.com/Szymon120000/Harmless-cloudflare-warp-iOS/main/uninstall.sh | sh
```

The scripts only install/remove this project's command and request connect/disconnect for the selected VPN profile. They do not change DNS settings or modify system networking files.

## License

MIT
