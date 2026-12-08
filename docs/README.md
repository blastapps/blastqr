# Documentation

<!-- TOC -->
* [How it works](#how-it-works)
* [How to use blastQR app](#how-to-use-blastqr-app)
  * [Sending a file](#sending-a-file)
  * [Receiving a file](#receiving-a-file)
  * [Additional information](#additional-information)
* [Using the command-line tool](#using-the-command-line-tool)
* [Password encryption](#password-encryption)
* [Protocol](#protocol)
<!-- /TOC -->

## How it works

When you drop a file, blastQR detects what type of file it is and applies the appropiate compression to reduce the overall transfer size.

The data is then encoded into a continuous stream of standard QR codes that get shown on the sender's screen at a hgih frame rate.

On the receiver side you point the camera to the stream of QR codes and the original data starts to get reconstructed.

Internally, blastQR uses [RaptorQ](https://github.com/cberner/raptorq) codes to encode data. RaptorQ is a type of fountain code where the receiver can recover the file from any sufficiently large subset of frames. In practice this means that it's okay to miss frames from the sender device, so missed frames or pauses during scanning are not an issue. As long as the receiver keeps scanning codes it will eventually be able to reconstruct the original data.

## How to use blastQR app

### Sending a file
From the app's main screen, select the file or picture that you want to send.
The file will be encoded into a sequence of QR codes that you can then scan from another device that has blastQR installed.

### Receiving a file
On another device, scan the QR code sequence using the blastQR app by selecting the 'Receive' tab.\n\nThe files you receive are stored in the 'Received' tab within the app.\n\nTIP: If the scanning process suddenly stops tap on the screen to resume.

### Additional information
- Showing multiple codes at once (full-screen button) and raising the 'Playback speed' in Settings can increase the speed dramatically.
- You can also use blastQR to scan regular QR codes.

## Using the command-line tool

The `blastqr` command-line tool is a small Rust program that sends files from a terminal. It shows the QR code sequence in the terminal window, and you scan it with the app. Receiving is not supported.

> [!NOTE]
> Most terminals draw the codes with simple Unicode characters, which limits speed a lot, so only small files are practical there. Alternatives like Kitty, Ghostty, iTerm2 and WezTerm can draw much denser codes as images at high frame rates, reaching speeds similar to the app.

Install it with [Homebrew](https://brew.sh):

```sh
brew install blastapps/tap/blastqr
```

Then send one or more files:

```sh
blastqr report.pdf
blastqr photos/*            # several files
blastqr -e secrets.txt      # encrypt with a generated password
blastqr -c 4 --fps 30 a.zip # 4 codes at once, 30 frames per second
pbpaste | blastqr           # send the clipboard (macOS)
pg_dump mydb | blastqr --name mydb.sql
blastqr -                   # type or paste text, then Ctrl-D
```

While it runs, ↑/↓ change the speed and q quits. With `-e`, space shows the hidden password for 10 seconds.
Run `blastqr --help` for all options, or see the [CLI documentation](../cli/README.md).

## Password encryption

Without encryption, anyone who can see or record the QR codes can read the file.

With "Send password-encrypted" in the app, or `blastqr -e`, the file and its name are encrypted, and a recording of the codes is useless without the password.

> [!WARNING]
> - Don't show the password where a camera could record it.
> - A weak custom password can be guessed from a recording.
> - Encryption only protects the transfer. Once received, the file is saved decrypted like any other file.
> - Information about the file size is currently not encrypted and can be seen.

Files are encrypted with ChaCha20-Poly1305, and the key is derived from the password with Argon2id. Generated passwords are 12 random [Crockford Base32](https://www.crockford.com/base32.html) characters (60 bits), like `7K3M-Q9TX-2HVD`.

## Protocol

The transfer format is documented in [docs/protocol.md](protocol.md).