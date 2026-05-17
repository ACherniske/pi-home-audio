# Pi Home Audio

Whole-home synchronized audio using:

- Raspberry Pi 5 server
- Snapcast
- AirPlay (Shairport Sync)
- Snapweb
- Raspberry Pi audio clients

---

# Architecture

Phone / Spotify / AirPlay
        ↓
Shairport Sync
        ↓
Snapserver (Pi 5)
        ↓
Network Audio Stream
        ↓
Snapclients on other Raspberry Pis

---

# Server Features

- AirPlay receiver
- Snapcast server
- Web UI (Snapweb)
- Multi-room synchronized audio

---

# Install Server

On Raspberry Pi OS Lite:

```bash
git clone <repo-url>
cd pi-home-audio
./scripts/install-server.sh

