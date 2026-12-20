# Harmless Cloudflare WARP CLI for rootless iOS

A small shell command for NewTerm and other terminal apps on rootless iOS.

## Commands

```sh
warp on
warp off
warp rotate
warp status
warp help
```

## Requirements

- Rootless jailbreak using the standard `/var/jb` prefix
- Cloudflare's official 1.1.1.1 app installed
- WARP mode configured and its VPN profile approved in iOS Settings

## Install (no manual su required)

1. Open the repository's **Actions** tab.
2. Open the latest successful **Build rootless DEB** run.
3. Under **Artifacts**, download `harmless-warp-rootless-deb`.
4. Extract the ZIP to get the `.deb` file.
5. Open the `.deb` on your iPhone and choose Sileo or Zebra to install it.

The package installs the command at `/var/jb/usr/bin/warp`. Your package manager performs the privileged installation.

## Usage

Run these in NewTerm:

```sh
warp on
warp off
warp rotate
warp status
```

A reconnect does not guarantee a different public exit IP.

## Compatibility note

The command asks iOS's `scutil --nc` interface to control an existing VPN profile. Availability and profile visibility differ across iOS builds and jailbreak environments. If `scutil --nc` is unavailable or the WARP profile cannot be detected, it reports an error without claiming the operation succeeded.

If automatic profile detection fails, and `scutil --nc list` works, you can provide the profile UUID:

```sh
WARP_SERVICE_UUID="YOUR-PROFILE-UUID" warp status
```

## Uninstall

Remove **Harmless WARP CLI** from Sileo or Zebra like any other package.

## License

MIT
