# kde-bt-fix

A simple shell script to fix Bluetooth headphone disconnections on **Fedora KDE**.

## The Problem

On Fedora with KDE Plasma, Bluetooth headphones tend to randomly disconnect or stop pairing during use. This happens even when the internet connection remains stable, which rules out signal issues.

The root causes are:

- **Bluetooth autosuspend** — Linux enables power saving on the Bluetooth adapter by default, causing it to suspend and drop the connection
- **PipeWire audio priority** — PipeWire lacks the necessary system priority to maintain a stable audio stream, leading to drops

## What the script does

1. Disables Bluetooth autosuspend via `/etc/modprobe.d/bluetooth-autosuspend.conf`
2. Reloads the `btusb` kernel module so the change takes effect immediately
3. Sets real-time audio priority for PipeWire via `/etc/security/limits.d/pipewire.conf`
4. Adds your user to the `pipewire` group
5. Restarts the Bluetooth service

## Requirements

- Fedora Linux (tested on Fedora 44)
- KDE Plasma
- `sudo` access

## Usage

```bash
git clone https://github.com/your-username/kde-bt-fix.git
cd kde-bt-fix
chmod +x fix-bt-kde.sh
./fix-bt-kde.sh
```

After running, **log out and back in** for all changes to take effect.

## Tested on

| Distro | DE | Status |
|---|---|---|
| Fedora 44 | KDE Plasma 6 | ✔ Working |

---

> Feel free to open an issue if it doesn't work on your setup.