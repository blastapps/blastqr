<p align="center"><img src="docs/logo.jpg" width="120"/></p>
<h3 align="center">True offline file transfers over QR codes</h3>
<p align="center">
<img src="docs/hero.webp" width="800"/>
</p>

<p align="center">
<!--<a href="https://f-droid.org/packages/dev.blastapps.blastqr"><img src="docs/f-droid-badge.png" alt="Get it on F-Droid" height="44"/></a>-->
<a href="https://apps.obtainium.imranr.dev/redirect?r=obtainium://add/https://codeberg.org/blast/blastqr"><img src="docs/obtainium-badge.png" alt="Get it on Obtainium" height="44"/></a>
<a href="https://play.google.com/store/apps/details?id=dev.blastapps.blastqr"><img src="docs/google-play-badge.png" alt="Get it on Google Play" height="44"/></a>
<a href="https://apps.apple.com/app/id6831422458"><img src="docs/app-store-badge.png" alt="Download on the App Store" height="44"/></a>
<br/>
<b><a href="https://codeberg.org/blast/blastqr/releases/latest">macOS, Windows, Linux and command-line downloads</a></b>
</p>

<h3 align="center">See blastQR in action:</h3>
<div align="center">
<details>
<summary>Show video</summary>
<video src="https://github.com/user-attachments/assets/038a2567-70c8-47c8-b165-dea858d1aef3" controls width="360"></video>
</details>
</div>

# Introduction

blastQR is a file transfer application that lets you send files and data offline, without any kind of wireless connection: no Wi-Fi, Bluetooth or cell towers. Simply drop a file and it gets sent as a sequence of QR codes shown on your screen that one or multiple other devices can scan to receive the data without passing through the Internet.

It can be particularly useful during internet outages and it's also fast enough for everyday document, ebook, picture and small file transfers for example between a laptop and a smartphone. Files can also be broadcast on a large screen for multiple devices to receive. Transfers can optionally be password-encrypted to prevent malicious actors from reading them even if they have captured the QR codes.

blastQR is fully open-source, written in Flutter and Rust and currently available for Linux, Android, iOS, macOS and Windows. Additionally, the protocol is an open specification so that other software can freely implement support for sending and receiving blastQR transfers.

[Use cases](#use-cases) | [Features](#features) | [Documentation](docs/README.md) | [Development](#development) | [Speed Benchmarks](#real-world-benchmarks)

## Downloads

Downloads for all platforms are on the **[latest release page](https://codeberg.org/blast/blastqr/releases/latest)**.

<p align="center">
<img src="assets/download-qr.png" alt="QR code linking to the blastQR releases page" width="112"/><br/>
<sub>Scan to open the downloads page</sub>
</p>

## Use cases
- A quick way to send files from your phone to your laptop or vice versa, if files are not too big. Simple documents, PDFs, ebooks, .env, secret files, a few screenshots or photos. All of those are quite practical and fast to transfer.
- **Broadcast to multiple devices:** Share information by broadcasting on a large screen so multiple devices can receive data without requiring an internet connection.
- **Skip firewalls and network blocks**: Some networks block file sharing through LocalSend or similar methods. blastQR can be a useful solution for those cases.
- **Sensitive information:** Transfer files without relying on cloud services or network infrastructure. Always enable password encryption for sensitive data and ensure that the devices involved are not compromised.
- **Air-gapped systems**: Transfer files between devices without connecting them to a network.

## Features

- **Fully offline:** No internet, Wi-Fi, Bluetooth, servers or cell towers involved. Your data is transferred completely offline.
- **Password encryption:** You can optionally encrypt files with an auto-generated password or a custom one.
- **Cross-platform:** Android, iOS, macOS, Linux and Windows are supported and there's also a command-line tool that can send from a terminal, even over SSH.
- **One-to-many distribution:** Share the same file with multiple devices simultaneously using a single blastQR broadcast.
- **Media compression:** blastQR supports lossy image compression and video transcoding for quicker transfers.
- **Multiple codes on screen:** Shows multiple QR codes at once for higher speed. With 12 codes at 60 fps, transfers peak at around 1.7 MB/s.
- **Send multiple files in one go:** They're zipped into one transfer and unpacked into separate files on the receiver.
- **Sound feedback:** The receiver plays a short tone when it has the whole file, and the sender stops automatically when it hears it.
- **Start scanning at any point:** No need to catch every code, just keep the camera on the screen until it's done. Blurry or missed codes don't matter.
- **Regular QR scanner:** You can also scan normal QR codes and save them.
- **Built-in file manager**

### Command-line tool
Use it to send files from the command-line. Even from SSH. Check [How to use blastQR](/docs/README.md#using-the-command-line-tool) for the full documentation.

Install it with [Homebrew](https://brew.sh):

```sh
brew install blastapps/tap/blastqr
```

Example usage:
```sh
blastqr report.pdf
blastqr photos/*            # several files
blastqr -e secrets.txt      # encrypt with a generated password
blastqr -c 4 --fps 30 a.zip # 4 codes at once, 30 frames per second
pbpaste | blastqr           # send the clipboard (macOS)
```

> [!NOTE]
> Most terminals draw the codes with simple Unicode characters, which limits speed a lot, so only small files are practical there. Alternatives like Kitty, Ghostty, iTerm2 and WezTerm can draw much denser codes as images at high frame rates, reaching speeds similar to the app.

### Password encryption

Without encryption, anyone who can see or record the QR codes can read the file.

With "Send password-encrypted" in the app, or `blastqr -e`, the file and its name are encrypted, and a recording of the codes is useless without the password.

> [!WARNING]
> - Don't show the password where a camera could record it.
> - A weak custom password can be guessed from a recording.
> - Encryption only protects the transfer. Once received, the file is saved decrypted like any other file.
> - Information about the file size is currently not encrypted and can be seen.

Files are encrypted with ChaCha20-Poly1305, and the key is derived from the password with Argon2id. Generated passwords are 12 random [Crockford Base32](https://www.crockford.com/base32.html) characters (60 bits), like `7K3M-Q9TX-2HVD`.

## Real-world benchmarks

Currently reaching speeds of **1.7 MB/s** when the sender shows 12 codes simultaneously at 60 fps.
By default, senders play the sequence at 25 fps, and receivers run their camera at 60 fps if available, otherwise 30 fps. Some devices support 120 fps or more, so tuning these settings and the number of QR codes on screen can give much higher speeds.

| Codes on screen | Sender FPS | iPhone 17 | Galaxy S22 | Galaxy S10e |
|:-:|:-:|--:|--:|--:|
| 1 | 25 | 64 kB/s · 41.9 s | 59 kB/s · 45.3 s | 65 kB/s · 40.5 s |
| 2 | 60 | 284 kB/s · 9.3 s | – | – |
| 6 | 25 | 422 kB/s · 6.3 s | 392 kB/s · 6.8 s | **421 kB/s · 6.3 s** |
| 6 | 30 | 526 kB/s · 5.0 s | **518 kB/s · 5.1 s** | – |
| 6 | 60 | 1044 kB/s · 2.5 s | – | – |
| 12 | 60 | **1704 kB/s · 1.6 s** | – | – |

Each test sent a 2.6 MB file and each result is the best of 4 attempts. The camera preview ran at 60 fps on the iPhone and 30 fps on the Samsung phones.

Videos:
<details>
<summary>iPhone 17, 6 codes 60 fps - 1 MB/s</summary>
<video src="https://github.com/user-attachments/assets/4d1b6e2b-4303-4983-87fe-4ee483b9078e" controls width="360"></video>
</details>

<details>
<summary>iPhone 17, 8 codes 60 fps - 1.4 MB/s</summary>
<video src="https://github.com/user-attachments/assets/ac253f4d-a613-4e65-9b2c-4960c29ab9e6" controls width="360"></video>
</details>


# Development

## Building from source

You need:

- [Flutter](https://docs.flutter.dev/get-started/install) (stable channel, Flutter 3.41 / Dart 3.11 or newer)
- [Rust](https://www.rust-lang.org/tools/install) installed with rustup, which builds the RaptorQ and encryption libraries. The targets for your platform are installed automatically from `rust-toolchain.toml`.
- The usual platform tools: Xcode for iOS/macOS, Android Studio or the Android SDK for Android. Android also needs NDK 27 or newer.
- On Linux, the GStreamer development packages for the camera (`libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev gstreamer1.0-plugins-good` on Ubuntu/Debian).

```sh
git clone https://codeberg.org/blast/blastqr.git
cd blastqr
flutter pub get
flutter run
```

RaptorQ comes from the [raptorq_flutter](https://pub.dev/packages/raptorq_flutter) package, and encryption from [packages/blastqr_envelope/](packages/blastqr_envelope/). Both are built automatically.

`flutter test` runs the tests. It builds the native libraries for your computer first, which takes a while the first time.

## Verifying the Android APK

The APKs on the release page and on Obtainium can be checked with AppVerifier.

> [!WARNING]
> This only applies to the release page and Obtainium. Google Play builds are signed by Google and have a different fingerprint.

```
dev.blastapps.blastqr
60:E3:A6:C0:63:1D:C3:A0:0C:78:E4:C9:E4:89:B3:03:4F:A9:7D:49:D0:B9:3E:CF:56:B2:33:A8:C3:DD:F6:83
```

# Contributing

Most of the help needed right now is letting more people know about blastQR. If you found this app useful let others around you know about it. The more people, the more useful it gets :)

Code contributions are also more than welcome. Feel free to discuss your ideas in the issues section on this repo and contribute code. We will follow [Godot's contribution rules](https://contributing.godotengine.org/en/latest/development/contribution_rules.html) for now. Here are some things we need help with:
- Writing a webapp compatible with blastQR that can scan and send from a single offline html file.
- Rewriting the Rust CLI tool.

## Translations
Help is also needed with translations.
The app is currently available in the following languages:

- Arabic
- Catalan
- English
- Korean
- Português (Brasil)
- Spanish
- Russian (thanks to @okbuddy)

Translations are standard Flutter `.arb` files in `lib/l10n/`. To add a language, copy `app_en.arb`, translate the values and send it over. You can open an Issue, make a PR or send an email.

# About

## Acknowledgments

- [raptorq](https://github.com/cberner/raptorq), the RaptorQ implementation
- [zxing-cpp](https://github.com/zxing-cpp/zxing-cpp) and [flutter_zxing](https://github.com/khoren93/flutter_zxing) for QR scanning
- [RustCrypto](https://github.com/RustCrypto) for Argon2id and ChaCha20-Poly1305
- [flutter_soloud](https://github.com/alnitak/flutter_soloud) and [record](https://github.com/llfbandit/record)
- [flutter_rust_bridge](https://github.com/fzyzcjy/flutter_rust_bridge)

## Similar projects

- [txqr](https://github.com/divan/txqr): data transfer over animated QR codes
- [libcimbar](https://github.com/sz3/libcimbar): high-density color barcodes for file transfer
- [qrs](https://github.com/qifi-dev/qrs): Stream data through multiple QRCodes
- [decimen](https://github.com/bashalarmistalt/decimen-optical-transfer): fountain-coded QR file transfer

## How does blastQR differ from other QR code file transfer projects?

Sending files over QR codes isn't a new idea. blastQR tries to improve on this idea by providing better ease of use with a native app that runs entirely on your device, the ability to password-encrypt transfers, and increased speeds compared to other QR code solutions.

## App Store and Play Store publishing

blastQR is published on the App Store and Play Store by [Blast Studio Inc.](https://blastapps.dev), an independent app development studio based in Seoul, Korea.

The store versions are built from the tagged releases in this repository.

## Author's AI use disclosure

blastQR is not "vibe coded" software but rather developed with AI as an assistant (up until now Claude Code). The parts in the current codebase that were completely generated by AI are: The Rust CLI tool, most of the unit tests, and the Arabic, Spanish, Korean translations.

## Licensing & Acknowledgements

blastQR is licensed under the [GNU Affero General Public License v3.0](LICENSE) or any later version.

Bundled third-party components keep their own licenses:

- [Jersey 25](https://github.com/scfried/soft-type-jersey) font, SIL Open Font License 1.1 ([fonts/Jersey25/OFL.txt](fonts/Jersey25/OFL.txt))
- [raptorq](https://github.com/cberner/raptorq) crate, Apache License 2.0 ([assets/licenses/raptorq.txt](assets/licenses/raptorq.txt))
- [argon2](https://github.com/RustCrypto/password-hashes) and [chacha20poly1305](https://github.com/RustCrypto/AEADs) crates, MIT or Apache License 2.0
