# Crono-Copy for macOS: clipboard history in the menu bar

[![Latest release](https://img.shields.io/github/v/release/tiadiff/Crono-Copy)](https://github.com/tiadiff/Crono-Copy/releases/latest)
[![Build](https://github.com/tiadiff/Crono-Copy/actions/workflows/build.yml/badge.svg)](https://github.com/tiadiff/Crono-Copy/actions/workflows/build.yml)
![macOS 11 or later](https://img.shields.io/badge/macOS-11%2B-000000)
![Swift](https://img.shields.io/badge/Swift-AppKit-F05138)
[![MIT license](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

A small clipboard manager for the Mac. It remembers the last 20 texts that you copied with `Cmd+C` and shows them under an icon in the menu bar. Click one to have it back on the clipboard.

<img src="docs/images/clipboard-history-macos-menu-bar.png" width="300" alt="Crono-Copy open in the macOS menu bar with the list of the copied texts">

**[Download](https://github.com/tiadiff/Crono-Copy/releases/latest)** · [Install it](#install) · [Good to know](#good-to-know) · [Build from source](#build-from-source) · [Changes](CHANGELOG.md)

## Features

- **Native and small.** One Swift file with AppKit, no other libraries, no Dock icon.
- **One app for every Mac,** with Apple Silicon or Intel.
- **Remembers after a restart.** The history is saved on your Mac.
- **Light and dark menu bar,** with a standard system icon.
- **One click to clear everything,** with *Reset History*.

## Install

1. Download `Crono-Copy-macOS.zip` from the [latest release](https://github.com/tiadiff/Crono-Copy/releases/latest) and extract it. The app is `ClipboardHistory.app`.
2. Move it to *Applications* and open it.
3. The app is not signed by an identified developer, so macOS blocks it the first time. Allow it in *System Settings > Privacy & Security*, with *Open Anyway*.

The icon appears at the top right of the screen. To open the app at every login, add it in *System Settings > General > Login Items*.

You need macOS 11 Big Sur or later. GitHub builds the app and tries it on two Macs with macOS 26, one with Apple Silicon and one with Intel.

## Good to know

- **The history is a plain text file:** `~/Library/Application Support/com.user.clipboardhistory/history.json`. If you copy a password, it is saved there until it is pushed out or you use *Reset History*.
- Only texts are kept, not images or files.
- The menu shows the first 30 characters of each text. The whole text is copied.

## Build from source

You need the Xcode Command Line Tools (`xcode-select --install`).

```sh
git clone https://github.com/tiadiff/Crono-Copy.git
cd Crono-Copy
sh build_app.sh
```

The script compiles `ClipboardManager.swift` for both processors and creates `ClipboardHistory.app` in the same folder.

## On Windows?

[Crono-Copy for Windows](https://github.com/tiadiff/Crono-Copy-Windows) does the same in the system tray.

## License

[MIT](LICENSE)
