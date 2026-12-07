# DXPinsta

An open-source, lightweight MRE (`.vxp`) client designed for `240x320` keypad feature phones, featuring a 5-tab layout (`Home`, `Grid`, `Bell`, `Stry`, `Me`), button navigation with touch-pointer simulation, and a local `200 OK` relay server.

## Features
- **5-Tab Interface:** Switch across `Home`, `Grid`, `Bell`, `Stry`, and `Me` views.
- **Keypad + Pointer Controls:** Built for physical feature phone keys with simulated touch-pointer movement.
- **Local Relay Sync:** Connects to a lightweight Python relay server (`ok_server.py`) for `200 OK` responses and sync status updates.
- **Customizable & Open:** Free to fork, modify, and adapt for custom MRE or feature phone experiments.

## Controls
- **Navigation Keys:** Move across tabs and feed items.
- **Key 5 / OK:** Select item or toggle like.
- **Key 6:** Move simulated touch pointer.
- **Key 9:** Trigger server sync (`200 OK` relay).

## Build (`proot-distro`+Termux(android))
Run inside your MRE build directory:
```bash
make
