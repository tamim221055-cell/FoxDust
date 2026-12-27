
#!/data/data/com.termux/files/usr/bin/bash

GREEN="\033[1;32m"
YELLOW="\033[1;33m"
CYAN="\033[1;36m"
RED="\033[1;31m"
RESET="\033[0m"

TOOL_NAME="foxdust"
AUTHOR="TAMIM"
REPO_URL="https://github.com/msrofficial/WiFuX"
BIN_DIR="$PREFIX/bin"
SCRIPT_DIR="$(pwd)"

echo -e "${GREEN}[+] Updating packages...${RESET}"
pkg update -y && pkg upgrade -y

echo -e "${GREEN}[+] Installing required packages...${RESET}"
pkg install root-repo -y
pkg install git tsu python wpa-supplicant pixiewps iw -y

if [ ! -d "FoxDust" ] && [ ! -f "main.py" ]; then
    echo -e "${GREEN}[+] Cloning FoxDust repository...${RESET}"
    git clone "$REPO_URL" FoxDust
    cd FoxDust || exit 1
elif [ -d "FoxDust" ]; then
    cd FoxDust || exit 1
fi

echo -e "${GREEN}[+] Installing Python dependencies...${RESET}"
pip install -r requirements.txt --break-system-packages

chmod +x main.py

echo -e "${GREEN}[+] Setting up '$TOOL_NAME' command...${RESET}"

FOX_BIN="$BIN_DIR/$TOOL_NAME"
SCRIPT_DIR="$(pwd)"

cat > "$FOX_BIN" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
# FoxDust by $AUTHOR
cd "$SCRIPT_DIR" || exit 1

case "\$1" in
  update)
    echo -e "\033[1;32m[+] Pulling latest...\033[0m"
    git reset --hard HEAD >/dev/null 2>&1
    git pull origin main
    pip install -r requirements.txt --break-system-packages >/dev/null 2>&1
    chmod +x main.py
    echo -e "\033[1;32m[✓] FoxDust updated.\033[0m"
    exit 0
    ;;
  help)
    python help.py 2>/dev/null || echo "FoxDust by $AUTHOR - no help.py"
    exit 0
    ;;
  fix)
    bash fix.sh 2>/dev/null || echo "No fix.sh"
    exit 0
    ;;
  contact)
    python contact.py 2>/dev/null || echo "FoxDust by $AUTHOR - no contact.py"
    exit 0
    ;;
  menu)
    sudo python main.py
    exit 0
    ;;
  old)
    sudo python w1.py -i wlan0 -K
    exit 0
    ;;
  "")
    sudo python main.py -i wlan0 -K
    ;;
  *)
    sudo python main.py "\$@"
    ;;
esac
EOF

chmod +x "$FOX_BIN"

echo -e "\n${GREEN}[✓] FoxDust setup complete.${RESET}"

echo -e "\n${CYAN}╔══════════════════════════════════════════════╗${RESET}"
echo -e "${CYAN}║        🦊  FoxDust  —  by TAMIM  🦊          ║${RESET}"
echo -e "${CYAN}╚══════════════════════════════════════════════╝${RESET}"

echo -e "\n${GREEN}  ┌─ Available Commands ──────────────────────┐${RESET}"
echo -e "  │  ${YELLOW}$TOOL_NAME${RESET}         → Run FoxDust"
echo -e "  │  ${YELLOW}$TOOL_NAME update${RESET}  → Pull latest"
echo -e "  │  ${YELLOW}$TOOL_NAME help${RESET}    → Show help"
echo -e "  │  ${YELLOW}$TOOL_NAME fix${RESET}     → Fix root/superuser"
echo -e "  │  ${YELLOW}$TOOL_NAME contact${RESET} → Contact TAMIM"
echo -e "  │  ${YELLOW}$TOOL_NAME menu${RESET}    → Interactive menu"
echo -e "  │  ${YELLOW}$TOOL_NAME old${RESET}     → Old engine"
echo -e "${GREEN}  └───────────────────────────────────────────┘${RESET}"

echo -e "\n${RED}  ⚡ If '$TOOL_NAME' shows 'no superuser binary detected':${RESET}"
echo -e "     → Try: ${YELLOW}$TOOL_NAME fix${RESET}"
echo -e "     → Still broken? https://github.com/msrofficial/fix-termux-root${RESET}"

echo -e "\n${CYAN}══════════════════════════════════════════════${RESET}"
echo -e "${GREEN}  ✅ All done! Type '$TOOL_NAME' to start.${RESET}"
echo -e "${CYAN}══════════════════════════════════════════════${RESET}\n"
