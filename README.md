# tobynwuba/homebrew-tap

Homebrew formulae for [SyncRoom](https://github.com/tobynwuba/syncroom).

| Formula | What it installs |
| --- | --- |
| `syncroom-owntone` | OwnTone 29.4 from [tobynwuba/owntone-server](https://github.com/tobynwuba/owntone-server) with the PulseAudio NULL-stream flush fix and the latency servo for the local output. Built from source, with libinotify-kqueue. |
| `syncroom` | The `syncroom` command, the SyncRoom UI, the macOS helpers and templates. Depends on `syncroom-owntone`, `node`, `ffmpeg` and `pulseaudio`. |

## Install

    brew trust tobynwuba/tap
    brew install tobynwuba/tap/syncroom
    syncroom setup

`syncroom setup` installs the BlackHole 2ch cask (macOS asks for an admin
password), copies the patched OwnTone and the helpers into `~/audio`, writes
the LaunchAgents, walks through the Soloist API key and Spotify Connect
pairing, and writes `~/audio/syncroom-config.json`.

Homebrew refuses to load formulae from a tap it does not trust. If
`brew install` stops with an untrusted tap error, run `brew trust tobynwuba/tap`
once, then install again.

After `brew upgrade syncroom`, run `syncroom setup` again. Existing config,
the OwnTone config and database, and the Soloist pairing are kept, and services
that are already running are left alone unless you pass `--restart`.

    syncroom status
    syncroom uninstall          # keeps config, database and Soloist pairing
    syncroom uninstall --purge  # also removes config, database and Soloist pairing

The existing `install.sh` in the SyncRoom repo still works and is unchanged in
its default behaviour. `syncroom setup` calls it with extra options.

## Releases

`syncroom` is built from the [v0.1.0](https://github.com/tobynwuba/syncroom/releases/tag/v0.1.0)
release, and `syncroom-owntone` from the [syncroom-29.4.1](https://github.com/tobynwuba/owntone-server/releases/tag/syncroom-29.4.1)
release of the OwnTone fork.
