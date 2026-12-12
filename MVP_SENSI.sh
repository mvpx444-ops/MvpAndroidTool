#!/data/data/com.termux/files/usr/bin/bash
# MVP SENSI - safe Termux utility. No root/system governor changes.
set -u

RED='\033[1;31m'; WHITE='\033[1;37m'; GREEN='\033[1;32m'; CYAN='\033[1;36m'; YELLOW='\033[1;33m'; RESET='\033[0m'
APP_DIR="$(cd "$(dirname "$0")" && pwd)"
INSTAGRAM_URL='https://www.instagram.com/mvpx444/'
FEEDBACK_URL='https://ig.me/m/mvpx444'

clear_screen(){ printf '\033[2J\033[H'; }
header(){ printf "${RED}========================================${RESET}\n${WHITE}               MVP SENSI${RESET}\n${RED}========================================${RESET}\n\n"; }
pause(){ printf '\n%s' 'Press Enter to continue...'; IFS= read -r _ </dev/tty; }

show_logo(){
  if command -v chafa >/dev/null 2>&1 && [ -f "$APP_DIR/MVP_SENSI_LOGO.png" ]; then
    chafa --colors full --symbols block --size 42x16 "$APP_DIR/MVP_SENSI_LOGO.png" 2>/dev/null || true
  else
    printf "${RED}       __  __ _   ___   ____  _____${RESET}\n${WHITE}      |  \\/  | | | \\ \\ / /  \\/  |${RESET}\n${RED}      | |\\/| | | | |\\ V /| |\\/| |${RESET}\n${WHITE}      |_|  |_| |_| |_|\\_/ |_|  |_|${RESET}\n"
  fi
}

# Slow terminal color inversion; this is a terminal effect, not the phone's hardware screen.
blink_screen(){
  local i
  for i in 1 2 3; do
    printf '\033[?25l\033[2J\033[41;37m'
    printf '\n\n\n             MVP SENSI\n                 DONE\n'
    sleep 0.45
    printf '\033[2J\033[40;31m'
    printf '\n\n\n             MVP SENSI\n                 DONE\n'
    sleep 0.45
  done
  printf '\033[0m\033[?25h'
  clear_screen
}

startup_animation(){
  clear_screen
  show_logo
  printf "\n${WHITE}              MVP SENSI${RESET}\n\n${CYAN}       Initializing performance tools${RESET}\n"
  local frame
  for frame in ' [        ]' ' [==      ]' ' [====    ]' ' [======  ]' ' [========]' ; do
    printf "\r${CYAN}          Loading%s${RESET}" "$frame"
    sleep 0.35
  done
  sleep 0.25
  clear_screen
}

run_step(){
  local label="$1"; shift
  local start end elapsed
  start=$(date +%s)
  printf "${CYAN}[*] %s...${RESET}\n" "$label"
  "$@"
  local status=$?
  end=$(date +%s); elapsed=$((end-start))
  if [ "$status" -eq 0 ]; then
    printf "${GREEN}[DONE] %s — %s sec${RESET}\n\n" "$label" "$elapsed"
  else
    printf "${YELLOW}[SKIPPED] %s — %s sec (not available)${RESET}\n\n" "$label" "$elapsed"
  fi
  return 0
}

step_sync(){ sync; }
step_device_info(){
  printf "    Device: %s %s\n" "$(getprop ro.product.brand 2>/dev/null)" "$(getprop ro.product.model 2>/dev/null)"
  printf "    Android: %s\n" "$(getprop ro.build.version.release 2>/dev/null)"
}
step_storage(){ df -h "$HOME" 2>/dev/null | head -n 2; }
step_temp_cleanup(){
  if [ -n "${TMPDIR:-}" ] && [ -d "$TMPDIR" ]; then
    find "$TMPDIR" -mindepth 1 -maxdepth 1 -type f -delete 2>/dev/null
  else
    return 1
  fi
}

phone_booster(){
  clear_screen; header
  printf "${WHITE}             PHONE BOOSTER${RESET}\n\n"
  local total_start total_end
  total_start=$(date +%s)
  run_step 'Reading device information' step_device_info
  run_step 'Checking Termux storage' step_storage
  run_step 'Cleaning temporary files created by MVP SENSI / Termux' step_temp_cleanup
  run_step 'Syncing pending file writes' step_sync
  total_end=$(date +%s)
  printf "${GREEN}PHONE BOOST TASKS COMPLETED${RESET}\n"
  printf "${WHITE}Total time: %s sec${RESET}\n" "$((total_end-total_start))"
  printf "${YELLOW}Note: Android restricts system-level CPU/GPU/RAM tuning without special permissions.${RESET}\n"
  blink_screen
  pause
}

launch_game(){
  local game_name="$1" package="$2" total_start total_end start elapsed
  clear_screen; header
  printf "${WHITE}             GAME BOOSTER${RESET}\n"
  printf "Selected: %s\n\n" "$game_name"
  total_start=$(date +%s)
  run_step 'Preparing Termux session (file sync)' step_sync
  start=$(date +%s)
  printf "${CYAN}[*] Sending game launch request...${RESET}\n"
  if command -v monkey >/dev/null 2>&1; then
    monkey -p "$package" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
    local status=$?
  else
    local status=127
  fi
  elapsed=$(($(date +%s)-start))
  if [ "$status" -eq 0 ]; then
    printf "${GREEN}[DONE] Launch request sent — %s sec${RESET}\n\n" "$elapsed"
  else
    printf "${YELLOW}[INFO] Launch request could not be completed — %s sec. If the game is not installed, install it first.${RESET}\n\n" "$elapsed"
  fi
  total_end=$(date +%s)
  printf "${GREEN}GAME BOOST TASKS COMPLETED${RESET}\n"
  printf "Total time: %s sec\n" "$((total_end-total_start))"
  printf "${YELLOW}This performs safe session preparation; it does not alter game files, sensitivity, FPS limits, or CPU/GPU settings.${RESET}\n"
  blink_screen
  pause
}

game_menu(){
  while true; do
    clear_screen; header
    printf "${WHITE}               GAME BOOSTER${RESET}\n\n"
    printf "1. Free Fire\n2. Free Fire MAX\n0. Back\n\nSelect game: "
    IFS= read -r choice </dev/tty
    case "$choice" in
      1) launch_game 'Free Fire' 'com.dts.freefireth'; return ;;
      2) launch_game 'Free Fire MAX' 'com.dts.freefiremax'; return ;;
      0) return ;;
      *) printf "${RED}Invalid option.${RESET}\n"; sleep 1 ;;
    esac
  done
}

about_screen(){
  clear_screen; header
  cat <<'ABOUT'
ABOUT MVP SENSI

ABOUT THE DEVELOPER

Real Name: Vaibhav Sharma
Known As: MVP444

MVP444 is focused on mobile technology, phone optimization, and gaming performance.

MVP SENSI is designed to help users manage device performance and enhance their mobile gaming experience through performance-focused tools.

MVP SENSI is a performance-focused project, not a hacking or malicious application.

DEVELOPED & MANAGED BY MVP444
ABOUT
  pause
}

open_url(){
  local url="$1"
  # Try the Instagram app first for Instagram links, then Android's default browser/app.
  if command -v am >/dev/null 2>&1; then
    case "$url" in
      https://www.instagram.com/*|https://ig.me/*)
        am start -a android.intent.action.VIEW -d "$url" -p com.instagram.android >/dev/null 2>&1 && return 0
        ;;
    esac
    am start -a android.intent.action.VIEW -d "$url" >/dev/null 2>&1 && return 0
  fi
  if command -v termux-open-url >/dev/null 2>&1; then
    termux-open-url "$url" >/dev/null 2>&1 && return 0
  fi
  printf "\nUnable to open link. Please install Instagram or open this URL manually:\n%s\n" "$url"
  pause
}

startup_animation
while true; do
  clear_screen; header
  printf "1. Phone Booster\n"
  printf "2. Game Booster\n"
  printf "3. About MVP SENSI\n"
  printf "4. Social Media\n"
  printf "5. Feedback\n"
  printf "0. Exit\n\nSelect option: "
  IFS= read -r choice </dev/tty
  case "$choice" in
    1) phone_booster ;;
    2) game_menu ;;
    3) about_screen ;;
    4) open_url "$INSTAGRAM_URL" ;;
    5) open_url "$FEEDBACK_URL" ;;
    0) clear_screen; printf "${WHITE}MVP SENSI closed.${RESET}\n"; exit 0 ;;
    *) printf "${RED}Invalid option.${RESET}\n"; sleep 1 ;;
  esac
done
