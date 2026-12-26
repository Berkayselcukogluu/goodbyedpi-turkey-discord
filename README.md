# GoodbyeDPI Turkey & Discord-Only Presets

Pre-configured Windows batch scripts and service installers for **GoodbyeDPI (`0.2.3rc3-2`)**, including an optimized **Discord-only (`--blacklist`)** preset designed to run automatically on Windows startup without slowing down general web browsing.

## Why Use the Discord-Only Preset?

Standard global presets (such as `-5` with Yandex DNS `77.88.8.8:1253`) apply out-of-order TLS packet fragmentation (`--reverse-frag`) and distant DNS routing to **all** network traffic on the PC. This can add significant DNS and TLS handshake latency to normal sites (streaming, local e-commerce, banking, government portals).

The optimized Discord-only preset solves both issues:
- **Targeted DPI Bypass (`--blacklist`):** Applies `-5` only to domains listed in `discord_blacklist.txt`, leaving all other websites at native connection speed.
- **Low-Latency DNS:** Uses Google DNS (`8.8.8.8:53` / `2001:4860:4860::8888:53`) and works seamlessly alongside Windows 11 native DNS-over-HTTPS (DoH).
- **Resilient Windows Service:** Configures `BFE/Tcpip` service dependencies and automatic crash recovery (`sc failure`) for reliable startup.

## Quick Start (Recommended)

1. **Place in a permanent folder** (for example, `C:\GoodbyeDPI`). Do not move or delete the folder after installing the service.
2. **Test before installing:**
   - Double-click `test_discord_only.cmd` and approve the UAC prompt.
   - Verify that Discord connects (text, media, and voice).
3. **Install as an automatic Windows Service:**
   - Right-click `service_install_discord_only.cmd` and select **Run as administrator**.
   - GoodbyeDPI will now start automatically in the background on every boot.
4. **Uninstall at any time:**
   - Right-click `service_remove.cmd` and select **Run as administrator**.

## Included Files

| File | Description |
| :--- | :--- |
| `discord_blacklist.txt` | Discord core, gateway, media, CDN, and activity domains for `--blacklist`. |
| `test_discord_only.cmd` | Interactive foreground test script using `-5`, `discord_blacklist.txt`, and Google DNS. |
| `service_install_discord_only.cmd` | Hardened Windows Service installer with auto-start, `BFE/Tcpip` dependency, and crash recovery. |
| `service_remove.cmd` | Stops and removes the `GoodbyeDPI` service and `WinDivert` driver. |
| `turkey_dnsredir*.cmd` | Interactive Turkey ISP / Superonline fallback presets (`-5`, `-9`, `--set-ttl 3`, `--set-ttl 5`). |
| `service_install_dnsredir_turkey*.cmd` | Windows Service installers for the Turkey ISP / Superonline fallback presets. |
| `x86/` & `x86_64/` | Official GoodbyeDPI and WinDivert binaries (`0.2.3rc3-2`). |
| `licenses/` | Upstream licenses (`GoodbyeDPI`, `WinDivert`, `getline`, `uthash`). |

## Operational Notes

- **Windows 11 DoH (Optional):** If your ISP intercepts UDP port 53, enable Windows 11 native **DNS-over-HTTPS (Encrypted only)** for `8.8.8.8` / `8.8.4.4` in Network Settings — no changes to the service are required.
- **Windows Defender:** Security signature updates may occasionally flag `goodbyedpi.exe` or `WinDivert64.sys` as a PUA/HackTool. Add your permanent install directory to Windows Defender exclusions if the service fails to start after an update.
- **Fast Startup:** If the service appears running after boot but does not intercept traffic, disabling Windows Fast Startup (`Control Panel -> Power Options`) ensures a clean driver initialization.
- **Anti-Cheat Compatibility:** `WinDivert` is a kernel-mode packet driver. Some kernel anti-cheat systems may conflict with it while loaded.

## Credits & Licenses

- [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) by ValdikSS
- [WinDivert](https://github.com/basil00/WinDivert) by basil00

See the `licenses/` directory for full license texts.
