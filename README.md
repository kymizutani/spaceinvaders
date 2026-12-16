<div align="center">
  <img src="./images/logo.png" alt="Space Invaders Logo" width="400"/>
  <h3>A faithful recreation of the 1978 Taito arcade classic</h3>
</div>

## 👾 Quickstart

Ensure you have [Python](https://www.python.org/downloads/) (>=3.11) and [Git](https://git-scm.com/install/) installed.

```bash
git clone https://github.com/martianmr/spaceinvaders
cd spaceinvaders
pip install -r requirements.txt
python invaders.py
```

## 👾 Play in the Browser (HTML Version)

A standalone, single-file HTML5 port is included — no Python or dependencies required.

- **Online:** https://kymizutani.github.io/spaceinvaders/space-invaders.html
- **Local:** open [`docs/space-invaders.html`](./docs/space-invaders.html) in any modern browser. It works offline as a single file.

Controls match the desktop version (←/→ or A/D to move, Space to fire, P to pause, F for fullscreen), with on-screen touch buttons on touch devices. The high score is kept in the browser's `localStorage`.

## 👾 macOS App

Prebuilt macOS (Apple Silicon) bundles are published as [GitHub Release](https://github.com/kymizutani/spaceinvaders/releases) assets (`SpaceInvaders.dmg` / `SpaceInvaders.app.zip`), not tracked in this source tree. To rebuild from source:

```bash
./build_macos.sh   # produces dist/SpaceInvaders.app and dist/SpaceInvaders.dmg
open dist/SpaceInvaders.app
```

## 👾 Screenshots
<img src="./images/screenshot01.png" alt="Screenshot 1" width="400"/><img src="./images/screenshot02.png" alt="Screenshot 2" width="400"/>
<img src="./images/screenshot03.png" alt="Screenshot 3" width="400"/><img src="./images/screenshot04.png" alt="Screenshot 4" width="400"/>
<img src="./images/screenshot05.png" alt="Screenshot 5" width="400"/><img src="./images/screenshot06.png" alt="Screenshot 6" width="400"/>
<img src="./images/screenshot07.png" alt="Screenshot 7" width="400"/><img src="./images/screenshot08.png" alt="Screenshot 8" width="400"/>
<img src="./images/screenshot09a.png" alt="Screenshot 9" width="400"/><img src="./images/screenshot10a.png" alt="Screenshot 10" width="400"/>

## 👾 References

https://www.computerarcheology.com/Arcade/SpaceInvaders/  
https://spaceinvaders.fandom.com/wiki/Space_Invaders

## 👾 License

spaceinvaders is is released under the [MIT license](https://opensource.org/license/mit).
