#!/data/data/com.termux/files/usr/bin/bash

GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RED="\033[1;31m"
RESET="\033[0m"

echo -e "${GREEN}[+] FoxDust fix — checking root/superuser...${RESET}"

if ! command -v tsu >/dev/null 2>&1; then
    echo -e "${YELLOW}[+] Installing tsu...${RESET}"
    pkg install tsu -y
fi

if su -c id >/dev/null 2>&1; then
    echo -e "${GREEN}[✓] Root OK: $(su -c id)${RESET}"
else
    echo -e "${RED}[!] No root detected.${RESET}"
    echo -e "${YELLOW}    1. Open Magisk → Superuser → enable Termux${RESET}"
    echo -e "${YELLOW}    2. Run: tsu${RESET}"
    echo -e "${YELLOW}    3. If still broken: https://github.com/msrofficial/fix-termux-root${RESET}"
fi

echo -e "${GREEN}[+] Checking required tools...${RESET}"
for t in iw wpa_supplicant pixiewps python git; do
    if command -v "$t" >/dev/null 2>&1; then
        echo -e "  ${GREEN}✓${RESET} $t"
    else
        echo -e "  ${RED}✗${RESET} $t  → pkg install $t -y"
    fi
done

echo -e "${GREEN}[✓] Fix check complete.${RESET}"
