# MVP SENSI

## Install in Termux
Upload `MVP_SENSI.sh`, `MVP_SENSI_LOGO.png`, and `install.sh` to the root of the GitHub repository, then run:

```bash
pkg update -y && pkg install curl -y && curl -fsSL https://raw.githubusercontent.com/mvpx444-ops/MvpSensi/main/install.sh | bash
```

Launch:

```bash
bash ~/MVP_SENSI/MVP_SENSI.sh
```

## Included
- Phone Booster: device information, Termux storage check, cleanup of Termux temporary files, and filesystem sync.
- Game Booster: Free Fire and Free Fire MAX choices are always shown. There is no “Game Detected” status/button.
- About MVP SENSI, Social Media (opens the @mvpx444 Instagram profile), and Feedback (opens the Instagram DM link).
- Per-task elapsed time in seconds and a slow red/black terminal completion effect.

## Important limitations
This is a safe, non-root Termux utility. Android does not allow it to force CPU/GPU/RAM performance, change game sensitivity, or guarantee FPS gains. The completion flash is a terminal color effect, not a hardware screen flash. Game launch depends on Android's installed-app and launcher permissions.
