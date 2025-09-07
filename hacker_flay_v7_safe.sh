#!/usr/bin/env bash
# CYBER FLAY v7 (SAFE) — educational OSINT & utilities toolkit
# IMPORTANT: This SAFE edition does NOT include tools for defacement, exploitation, or anything illegal.
# Use only for legal/authorized testing, education, and bug-bounty where you have permission.

set -euo pipefail
IFS=$'\n\t'

# Colors
R='\033[1;31m'; G='\033[1;32m'; Y='\033[1;33m'; B='\033[1;34m'; C='\033[1;36m'; M='\033[1;35m'; N='\033[0m'

# ---------- Banner (seram skull) ----------
banner(){
  clear
  cat <<'EOF'
      ______
   .-'      `-.
  /            \
 |,  .-.  .-.  ,|
 | )(_o/  \o_)( |
 |/     /\     \|
 (_     ^^     _)
  \__|IIIIII|__/
   | \IIIIII/ |
   \          /
    `--------`
EOF
  echo -e "${G}        CYBER FLAY v7 (SAFE)${N}"
  # scrolling line once
  msg=">>> TOOLS INI DIBUAT OLEH CYBER FLAY <<<"
  for ((i=0;i<${#msg};i++)); do
    case $((i%4)) in 0) col="$C";; 1) col="$G";; 2) col="$Y";; 3) col="$M";; esac
    printf "%s" "${col}${msg:$i:1}${N}"
    sleep 0.01
  done
  printf "\n\n"
}

pause(){ read -rp "Tekan Enter untuk lanjut..." _; }

# ---------- OSINT (passive, 6 features) ----------
osint_menu(){
  while true; do
    clear
    echo -e "${B}===== OSINT (Passive) =====${N}"
    echo "1) IP Geolocation (ipapi)"
    echo "2) DNS Lookup (hackertarget)"
    echo "3) Subdomain Finder (crt.sh)"
    echo "4) HTTP Header Grabber (curl -I)"
    echo "5) Website Tech Detect (WhatCMS demo)"
    echo "6) Cek Username (50 situs) - passive profile existence check"
    echo "0) Kembali"
    read -rp "Pilih (0-6): " O
    case "$O" in
      1) read -rp "IP: " ip; curl -s "https://ipapi.co/$ip/json/" || echo "Gagal"; pause ;;
      2) read -rp "Domain: " d; curl -s "https://api.hackertarget.com/dnslookup/?q=$d" || echo "Gagal"; pause ;;
      3) read -rp "Domain: " d; echo "Mencari subdomain (crt.sh output)..."; curl -s "https://crt.sh/?q=%25.$d&output=json" | sed 's/},{/\n/g' || echo "Gagal"; pause ;;
      4) read -rp "Domain/URL (contoh: https://example.com): " d; curl -Is "$d" 2>/dev/null || echo "Gagal ambil header"; pause ;;
      5) read -rp "URL/Domain: " d; echo "WhatCMS demo (may be limited):"; curl -s "https://api.whatcms.org/?key=DEMO&url=$d" || echo "Gagal"; pause ;;
      6)
        read -rp "Username: " user
        echo "Memeriksa 50 situs untuk: $user (passive existence check)"
        UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/115 Safari/537.36"
        sites=(
"facebook.com" "instagram.com" "twitter.com" "tiktok.com/@" "github.com" "gitlab.com" "reddit.com/user" "pinterest.com" "medium.com/@" "stackoverflow.com/users"
"quora.com/profile" "tumblr.com" "flickr.com/people" "vimeo.com" "soundcloud.com" "open.spotify.com/user" "steamcommunity.com/id" "discord.com/users" "t.me" "linkedin.com/in"
"snapchat.com/add" "ok.ru/profile" "vk.com" "twitch.tv" "dailymotion.com" "about.me" "producthunt.com/@" "hackerone.com" "kaggle.com" "goodreads.com" "last.fm/user"
"wattpad.com/user" "archive.org/details" "trello.com" "notion.so" "canva.com" "dribbble.com" "behance.net" "deviantart.com" "flipboard.com" "slideshare.net" "tripadvisor.com/Profile"
"booking.com" "myanimelist.net/profile" "crunchyroll.com" "roblox.com/users" "patreon.com"
        )
        for s in "${sites[@]}"; do
          if [[ "$s" == *"/@"* || "$s" == *"/user" || "$s" == *"/users" || "$s" == *"/id" || "$s" == *"/in" || "$s" == *"/profile" || "$s" == *"/people" || "$s" == *"/add" || "$s" == *"/Profile" ]]; then
            url="https://${s}${user}"
          else
            url="https://${s}/${user}"
          fi
          code=$(curl -A "$UA" -m 8 -s -L -o /dev/null -w "%{http_code}" "$url" || echo "000")
          if [[ "$code" =~ ^(200|301|302)$ ]]; then
            echo -e "${G}[+] DITEMUKAN: ${url}${N}"
          else
            echo -e "${R}[-] TIDAK: ${url}${N}"
          fi
        done
        pause
        ;;
      0) break ;;
      *) echo "Pilihan tidak valid"; pause ;;
    esac
  done
}

# ---------- Menu Lain (10 utilities) ----------
menu_lain(){
  while true; do
    clear
    echo -e "${B}===== MENU LAIN (Utilities) =====${N}"
    echo "1) Cek Cuaca (wttr.in)"
    echo "2) Kalkulator (bc)"
    echo "3) Nama Hacker Random"
    echo "4) Chat AI (web)"
    echo "5) Base64 Encode/Decode"
    echo "6) Hash (MD5/SHA256)"
    echo "7) Password Generator (openssl)"
    echo "8) IP Public"
    echo "9) Speedtest (if installed)"
    echo "10) Kalender"
    echo "0) Kembali"
    read -rp "Pilih (0-10): " U
    case "$U" in
      1) read -rp "Kota: " k; curl -s "wttr.in/${k}?format=3"; pause ;;
      2) echo "Ketik 'quit' untuk keluar"; while read -rp "expr> " e; do [[ "$e" == "quit" ]] && break; echo "$e" | bc; done; pause ;;
      3) arr=("DarkGhost" "CyberNinja" "ShadowX" "NullByte" "RootKing"); echo "Nama: ${arr[$RANDOM % ${#arr[@]}]}"; pause ;;
      4) if command -v termux-open-url >/dev/null 2>&1; then termux-open-url "https://chat.openai.com"; else echo "Buka: https://chat.openai.com"; fi; pause ;;
      5) read -rp "Teks: " t; echo "Encode: $(echo -n "$t" | base64)"; echo "Decode: $(echo -n "$t" | base64 -d 2>/dev/null)"; pause ;;
      6) read -rp "Teks: " t; echo "MD5: $(echo -n "$t"|md5sum|awk '{print $1}')"; echo "SHA256: $(echo -n "$t"|sha256sum|awk '{print $1}')"; pause ;;
      7) openssl rand -base64 12; pause ;;
      8) curl -s ifconfig.me || echo "Gagal ambil IP publik"; pause ;;
      9) if command -v speedtest-cli >/dev/null 2>&1; then speedtest-cli; elif command -v speedtest >/dev/null 2>&1; then speedtest; else echo "Install speedtest via pkg install speedtest"; fi; pause ;;
      10) cal; pause ;;
      0) break ;;
      *) echo "Pilihan tidak valid"; pause ;;
    esac
  done
}

# ---------- Dark Web (informational) ----------
darkweb_menu(){
  clear
  echo -e "${R}== DARK WEB (EDUKASI) ==${N}"
  echo "- Link berikut adalah mirror/portal informasi. Untuk akses .onion yang sebenarnya gunakan Tor."
  read -rp "Tekan Enter untuk buka Hidden Wiki (informasi)..." _
  if command -v termux-open-url >/dev/null 2>&1; then
    termux-open-url "https://thehiddenwiki.org/"
  else
    if command -v xdg-open >/dev/null 2>&1; then
      xdg-open "https://thehiddenwiki.org/"
    else
      echo "Buka manual: https://thehiddenwiki.org/"
    fi
  fi
  pause
}

# ---------- About ----------
about_menu(){
  clear
  banner
  echo
  echo -e "${Y}>>> TOOLS INI DIBUAT OLEH CYBER FLAY <<<${N}"
  echo "Versi: v7 (SAFE)"
  echo "Author: FLAY"
  echo "Catatan: SAFE edition excludes any defacement/exploitation tools."
  pause
}

# ---------- Main menu ----------
main_loop(){
  while true; do
    clear
    banner
    echo
    printf "%b" "${G}┌────────────────────────────────────────────┐${N}\n"
    printf "%b" "${G}│  ${Y}[1] OSINT TOOLS                         ${G}│${N}\n"
    printf "%b" "${G}│  ${Y}[2] MENU LAIN (Utilities)              ${G}│${N}\n"
    printf "%b" "${G}│  ${Y}[3] DARK WEB (EDU)                     ${G}│${N}\n"
    printf "%b" "${G}│  ${Y}[4] ABOUT                              ${G}│${N}\n"
    printf "%b" "${G}│  ${Y}[0] KELUAR                              ${G}│${N}\n"
    printf "%b" "${G}└────────────────────────────────────────────┘${N}\n"
    read -rp "Pilih menu: " M
    case "$M" in
      1) osint_menu ;;
      2) menu_lain ;;
      3) darkweb_menu ;;
      4) about_menu ;;
      0) echo "Terima kasih!"; exit 0 ;;
      *) echo "Pilihan tidak valid"; pause ;;
    esac
  done
}

main_loop
