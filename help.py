#!/usr/bin/env python3
"""FoxDust help — by TAMIM"""

G = "\033[1;32m"
Y = "\033[1;33m"
C = "\033[1;36m"
X = "\033[0m"

print(f"""{C}
╔══════════════════════════════════════════════╗
║        🦊  FoxDust  —  by TAMIM  🦊          ║
╚══════════════════════════════════════════════╝
{X}
{Y}Commands:{X}
  foxdust                  Run main tool (default: wlan0)
  foxdust -i <iface> -K    Scan & attack on custom interface
  foxdust menu             Interactive menu
  foxdust help             Show this help
  foxdust update           Pull latest from GitHub
  foxdust fix              Fix root/superuser issues
  foxdust contact          Contact TAMIM
  foxdust old              Legacy engine

{Y}Options:{X}
  -i IFACE     Wireless interface (default: wlan0)
  -K           Enable attack mode
  -D           Deauth mode
  -P           Pixie Dust mode
  --legacy     Legacy engine

{Y}Requirements:{X}
  - Rooted Android (Magisk)
  - Termux (F-Droid)
  - wlan0 with monitor mode support

{Y}Author:{X} TAMIM
""")
