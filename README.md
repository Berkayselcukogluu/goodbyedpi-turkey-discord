# GoodbyeDPI Turkey & Discord-Only Presets

Pre-configured Windows batch scripts and service installers for **GoodbyeDPI (`0.2.3rc3-2`)**, including an optimized **Discord-only (`--blacklist`)** preset designed to run automatically on Windows startup without slowing down general web browsing.

## Why Use the Discord-Only Preset?

Standard global presets (such as `-5` with Yandex DNS `77.88.8.8:1253`) apply out-of-order TLS packet fragmentation (`--reverse-frag`) and distant DNS routing to **all** network traffic on the PC. This can add noticeable DNS and TLS handshake latency to normal sites (streaming, local e-commerce, banking, government portals).

The optimized Discord-only preset solves both issues:
- **Targeted DPI Bypass (`--blacklist`):** Applies `-5` only to domains listed in `discord_blacklist.txt`, leaving all other websites at native connection speed.
- **Low-Latency DNS + DoH Compatibility:** Routes plain DNS to Google DNS (`8.8.8.8:53` / `2001:4860:4860::8888:53`) for ISPs that do not hijack UDP/53, and pairs cleanly with **Windows 11 native DNS-over-HTTPS (DoH)** on ISPs that transparently intercept UDP port 53.
- **Resilient Windows Service:** Configures `BFE/Tcpip` service dependencies and automatic crash recovery (`sc failure`) for reliable startup.

## Quick Start (Recommended)

1. **Place in a permanent folder** (for example, `C:\GoodbyeDPI`). Do not move or delete the folder after installing the service.
2. **Test before installing:**
   - Right-click `test_discord_only.cmd` and select **Run as administrator**.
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
| `test_discord_only.cmd` | Interactive foreground test script using `-5`, `discord_blacklist.txt`, and Google DNS (requires Administrator). |
| `service_install_discord_only.cmd` | Hardened Windows Service installer with admin check, auto-start, `BFE/Tcpip` dependency, and crash recovery. |
| `service_remove.cmd` | Stops and removes the `GoodbyeDPI` service and `WinDivert` driver (with admin check). |
| `turkey_dnsredir*.cmd` | Interactive Turkey ISP / Superonline fallback presets (`-5`, `-9`, `--set-ttl 3`, `--set-ttl 5`). |
| `service_install_dnsredir_turkey*.cmd` | Windows Service installers for the Turkey ISP / Superonline fallback presets. |
| `x86/` & `x86_64/` | Official GoodbyeDPI and WinDivert binaries (`0.2.3rc3-2`). |
| `licenses/` | Upstream licenses (`GoodbyeDPI`, `WinDivert`, `getline`, `uthash`). |

## Operational Notes

- **Important — UDP/53 vs. Windows 11 DoH:** Many Turkish ISPs transparently intercept plain UDP port 53 DNS queries. If `discord.com` fails to resolve with `8.8.8.8:53`, enable Windows 11 native **DNS-over-HTTPS (Encrypted only)** for `8.8.8.8` / `8.8.4.4` (or `1.1.1.1`) in Network Settings, or fall back to one of the `turkey_dnsredir*.cmd` presets that use non-standard port `1253`.
- **Windows Defender:** Security signature updates may occasionally flag `goodbyedpi.exe` or `WinDivert64.sys` as a PUA/HackTool. Add your permanent install directory to Windows Defender exclusions if the service fails to start after an update.
- **Fast Startup:** If the service appears running after boot but does not intercept traffic, disabling Windows Fast Startup (`Control Panel -> Power Options`) ensures a clean driver initialization.
- **Anti-Cheat Compatibility:** `WinDivert` is a kernel-mode packet driver. Some kernel anti-cheat systems may conflict with it while loaded.

## Binary Integrity (SHA-256)

Bundled binaries are taken unmodified from official [GoodbyeDPI `0.2.3rc3-2` Releases](https://github.com/ValdikSS/GoodbyeDPI/releases/tag/0.2.3rc3-2). You can verify them locally with `Get-FileHash <file> -Algorithm SHA256`:

| File | SHA-256 |
| :--- | :--- |
| `x86/goodbyedpi.exe` | `66e202c9fce9e769e2bc791b7fd6f56f21eab59f607f4ed0724e0c68c430dd1f` |
| `x86/WinDivert.dll` | `625ffdd95bfabff32d0e8a95beabcd303c01c8bba73b90402d4e84d6e15dd8e5` |
| `x86/WinDivert32.sys` | `29ca5ceb59c9c6993a349e82b1fd46078e6f8a302764153ab84fa22e382fcdca` |
| `x86/WinDivert64.sys` | `e69b5ba3f0cd6cfb2983e442636e7f0b342b61b15264b0328317d4559c82cf50` |
| `x86_64/goodbyedpi.exe` | `8d412b094bb9c137ff25ba9a794d1122ecc84bb776debff6c249723a13cc31cd` |
| `x86_64/WinDivert.dll` | `6110bfa44667405179c3e15e12af1b62037e447ed59b054b19042032995e6c7e` |
| `x86_64/WinDivert64.sys` | `e69b5ba3f0cd6cfb2983e442636e7f0b342b61b15264b0328317d4559c82cf50` |

## Credits & Licenses

- [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) by ValdikSS
- [WinDivert](https://github.com/basil00/WinDivert) by basil00
- [GoodbyeDPI-Turkey](https://github.com/cagritaskn/GoodbyeDPI-Turkey) community Turkey/Superonline fallback presets

Preset scripts are released under the [MIT License](LICENSE). See the `licenses/` directory for full third-party license texts.
