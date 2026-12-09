# GlideCue Remote

GlideCue Remote lets you control a nearby Mac from an iPhone or Apple Watch. Use your phone as a Bluetooth trackpad or motion-controlled mouse, watch and control a shared Mac display, or open a desktop that fits the iPhone screen.

## Demo

[![GlideCue Remote demo showing a Mac connection, desktop controls, and Picture in Picture](docs/glidecue-demo.gif)](docs/glidecue-demo.mp4)

[Watch the 18-second demo](docs/glidecue-demo.mp4)

[Choose a connection mode](#choose-a-connection-mode) · [Quick start](#quick-start) · [Troubleshooting](#troubleshooting) · [Build from source](#build-from-source)

## Choose a Connection Mode

| Mode | What you can do | What you need |
| --- | --- | --- |
| **Bluetooth Remote** | Move the Mac pointer, click, drag, and scroll. Use the iPhone as a trackpad or air mouse, or control the pointer from Apple Watch. | GlideCue Remote receiver on the Mac, Bluetooth, and macOS Accessibility access. |
| **Linked Screen** | Share a specific Mac display to iPhone and interact with the live view. | A paired Mac running the GlideCue receiver and both devices on the same local network. Select a display on the Mac. |
| **Mirror Mac Screen** | See the same desktop on the Mac and iPhone. Use the split-view trackpad or enter full screen. | macOS Screen Sharing on a trusted local network. Sign in with an allowed Mac account or a dedicated VNC password. |
| **iPhone Desktop** | Open a separate desktop sized for the phone on a compatible Mac. | In **Built-in Screen Sharing**, this mode uses the Mac’s high-performance Screen Sharing path and requires compatible Mac account authentication. |
| **Closed-Lid Desktop** | Share a virtual display while a supported MacBook is closed. | GlideCue Remote Direct, the required macOS permissions, and the Closed-Lid Power helper. |

GlideCue Remote Direct also provides a receiver-backed fitted workspace that can move a selected Mac window onto a virtual display. This is a separate connection path from **iPhone Desktop** in **Built-in Screen Sharing**. [Screen Sharing Guide](docs/system-desktop.md)

## Quick Start

**Minimum OS versions** · iOS 18, watchOS 11, and macOS 14. Individual desktop features depend on the Mac edition, system support, and permissions.

### Pair an iPhone or Apple Watch

1. Open the GlideCue Remote receiver on your Mac. Use **Permissions & Setup** in the menu bar to find the relevant macOS settings.
2. Allow Bluetooth and enable the receiver under **System Settings → Privacy & Security → Accessibility** so it can move the system pointer.
3. Open GlideCue Remote on your iPhone or Apple Watch and select the Mac. Follow the pairing prompts and confirm the matching code when shown.
4. On iPhone, choose **Trackpad**, **Air Mouse**, or **Hybrid**. To pause or end control, use the Mac menu bar. The Mac emergency stop shortcut is **Control + Option + Command + Period**.

### Share a display with Linked Screen

1. Pair your iPhone with the Mac and connect both devices to the same local network. Allow local network access on iPhone when prompted.
2. Tap **Share** on the iPhone home screen or open **Linked Screen** and tap **Start Sharing**.
3. Choose the display in the Mac’s system picker. To reuse a remembered display, enable the receiver’s screen recording permission on the Mac.
4. Use the trackpad below the display or switch to direct touch. Stop sharing from the iPhone or the Mac menu bar when finished.

### Connect with macOS Screen Sharing

1. On your Mac, turn on **System Settings → General → Sharing → Screen Sharing** and check which accounts can connect.
2. On iPhone, open **Built-in Screen Sharing**. On your first visit, **Set Up & Find Mac** walks through Mac setup and local network discovery.
3. Choose **Mirror Mac Screen** or **iPhone Desktop**. Select a nearby Mac or enter its hostname or IP address. The standard VNC port is `5900`.
4. For mirroring, sign in with an allowed Mac account or a dedicated VNC password configured on the Mac. For **iPhone Desktop**, use the account currently signed in on the Mac. If the private desktop sign-in method is unavailable, the app offers **Switch to mirroring**.

## Controls and Display Options

- **Trackpad** supports one-finger pointer movement, taps, two-finger scrolling, and right-click gestures. **Air Mouse** uses iPhone motion while you hold **Move**. **Hybrid** combines motion control with touch adjustments.
- **Linked Screen** includes a live display, direct touch and trackpad controls, preview zoom, and text entry for supported Mac fields. The iPhone keeps text in a draft until you submit it.
- **Mirror Mac Screen** offers a split view with a trackpad, a full-screen view, display scaling, and observe-only mode. The session tools include keyboard input, modifier keys, arrow keys, shortcuts, and screenshots.
- **Control Guide** explains the available gestures from inside a desktop session. The connection guide can be reopened from the Mac discovery screen.
- **Picture in Picture** keeps the shared desktop visible on iPhone where supported. Use the session tool menu to enter or return from the floating view.
- **Closed-Lid Desktop** requires additional setup on the Direct edition. Start the session with the lid open and wait for **Ready to close the Mac lid** before closing it. [Closed-Lid Desktop Setup](docs/development.md#closed-lid-desktop)

## Connections and Stored Data

Bluetooth remote control sends pointer and motion input directly to the connected Mac. Linked Screen uses a local encrypted connection associated with the paired iPhone. Standard VNC mirroring is intended for a trusted local network.

For macOS Screen Sharing, successful sign-ins can be saved in the iPhone Keychain for reconnection. Touch and hold an entry in **My Macs** to remove its saved address and sign-in. To remove a Bluetooth pairing, use the forget option on the device or **Revoke All iPhone Pairings** from the receiver’s Mac menu.

## Troubleshooting

| Symptom | Check |
| --- | --- |
| The Mac does not appear for Bluetooth pairing | Keep the receiver open, allow Bluetooth on both devices, and bring them within range. |
| The Mac is connected but the pointer does not move | Confirm that Accessibility access is enabled for the copy of the receiver currently running on the Mac. |
| No Macs appear in local network discovery | Check iPhone Local Network access, make sure both devices are on the same network, and try the address displayed in the Mac’s Screen Sharing settings. |
| The Mac rejects your sign-in | Check the accounts allowed in Screen Sharing. If you chose **VNC Password**, use the dedicated password set for Screen Sharing. |
| The private desktop is unavailable | Check the Mac account and the server’s authentication support. When offered, use **Switch to mirroring** to continue with a mirrored session. |
| Linked Screen becomes delayed | Check the local connection. On the shared screen, **Stream Diagnostics** can show playback and control measurements while the desktop is moving. |

[Full Screen Sharing Guide](docs/system-desktop.md) · [Support Guide](docs/support-draft.md)

## Build from Source

Open `GlideCueRemote.xcodeproj` in Xcode. Select the **GlideCue Remote iPhone**, **GlideCue Remote Watch**, **GlideCue Remote Mac**, or **GlideCue Remote Mac Direct** scheme for the platform you want to build. Use physical devices to verify Bluetooth pairing and system-wide input.

| Path | Contents |
| --- | --- |
| `iPhone/` | Pointer controls, desktop sessions, local network discovery, and setup guides |
| `Mac/` | Menu bar receiver, pairing, pointer events, display capture, and video transport |
| `MacDirect/`, `LidPowerHelper/` | Direct edition virtual displays and closed-lid power support |
| `Watch/` | Apple Watch remote controls |
| `Shared/`, `Vendor/` | Shared protocols and vendored dependencies |
| `Tests/`, `scripts/` | Protocol checks and Mac installer packaging |

The Mac packaging script builds the standard edition by default. Use `--direct` for the Direct edition. The build guide covers scheme selection, signing, notarization, DMG packaging, and release checks. [Build and Release Guide](docs/development.md)

## License and Credits

GlideCue Remote builds on Umar Afzal’s [WatchPointer](https://github.com/umarz317/WatchPointer). The repository retains the upstream copyright and [MIT License](LICENSE).
