#!/data/data/com.termux/files/usr/bin/bash
set -e
pkg update -y
pkg install -y chafa
mkdir -p "$HOME/MVP_SENSI"
BASE_URL='https://raw.githubusercontent.com/mvpx444-ops/MvpSensi/main'
for file in MVP_SENSI.sh MVP_SENSI_LOGO.png; do
  curl -fL "$BASE_URL/$file" -o "$HOME/MVP_SENSI/$file"
done
chmod +x "$HOME/MVP_SENSI/MVP_SENSI.sh"
printf '\nMVP SENSI installed. Launch with:\n bash ~/MVP_SENSI/MVP_SENSI.sh\n'
