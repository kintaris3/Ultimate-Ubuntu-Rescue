#!/usr/bin/env bash

# Colors for terminal readability
BOLD='\033[1m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

print_banner() {
    clear
    cat << "BANNER_EOF"
 _   _ _ _   _                 _       
| | | | | |_(_)_ __ ___   __ _| |_ ___ 
| | | | | __| | '_ ` _ \ / _` | __/ _ \
| |_| | | |_| | | | | | | (_| | ||  __/
 \___/|_|\__|_|_| |_| |_|\__,_|\__\___|
  _   _ _                 _         ____                           
 | | | | |__  _   _ _ __ | |_ _   _|  _ \ ___  ___  ___ _   _  ___ 
 | | | | '_ \| | | | '_ \| __| | | | |_) / _ \/ __|/ __| | | |/ _ \
 | |_| | |_) | |_| | | | | |_| |_| |  _ <  __/\__ \ (__| |_| |  __/
  \___/|_.__/ \__,_|_| |_|\__|\__,_|_| \_\___||___/\___|\__,_|\___|
                                                                   
        /\_/\
       ( o.o )   "Don't panic! Let's fix this rig."
        > ^ <

        Code written by Christopher G. Pitts Jr.
BANNER_EOF
    echo ""
}

pause_prompt() {
    echo ""
    read -p "Press Enter to return to the Rescue Menu..."
}

# --- MODULE 1: FIX BROKEN PACKAGES & APT LOCKS ---
fix_packages() {
    echo -e "\n${BOLD}${CYAN}=== [1] Fixing Broken Packages & Stale APT Locks ===${NC}"
    sudo -v

    # Check if an actual apt/dpkg process is actively running before clearing locks
    if pgrep -x "apt|apt-get|dpkg|unattended-upgr" > /dev/null; then
        echo -e "${RED}Warning: An active package manager process is currently running in the background.${NC}"
        echo "Wait for it to finish before clearing locks to avoid database corruption."
        return 1
    fi

    echo "--> Checking for stale lock files..."
    sudo rm -f /var/lib/apt/lists/lock /var/cache/apt/archives/lock /var/lib/dpkg/lock*

    echo "--> Reconfiguring interrupted packages (dpkg --configure -a)..."
    sudo dpkg --configure -a

    echo "--> Repairing missing or broken dependencies (apt install -f)..."
    sudo apt update && sudo apt install -f -y

    echo -e "${GREEN}Package manager repair complete!${NC}"
}

# --- MODULE 2: DEEP DISK SPACE RECLAIMER ---
reclaim_space() {
    echo -e "\n${BOLD}${CYAN}=== [2] Deep Disk Space Reclaimer ===${NC}"
    sudo -v

    BEFORE=$(df -h / | awk 'NR==2 {print $4}')
    echo -e "Free space before cleanup: ${YELLOW}${BEFORE}${NC}\n"

    echo "--> Trimming systemd journal logs older than 7 days..."
    sudo journalctl --vacuum-time=7d

    echo "--> Cleaning APT package cache & unused dependencies..."
    sudo apt clean
    sudo apt autopurge -y

    if command -v snap &> /dev/null; then
        echo "--> Removing disabled/old Snap revisions..."
        LANG=C snap list --all | awk '/disabled/{print $1, $3}' | while read -r snapname revision; do
            sudo snap remove "$snapname" --revision="$revision"
        done
    fi

    if command -v flatpak &> /dev/null; then
        echo "--> Removing unused Flatpak runtimes..."
        flatpak uninstall --unused -y
    fi

    echo "--> Clearing user thumbnail cache..."
    rm -rf ~/.cache/thumbnails/*

    AFTER=$(df -h / | awk 'NR==2 {print $4}')
    echo -e "\n${GREEN}Cleanup complete! Free space is now: ${BOLD}${AFTER}${NC} (was ${BEFORE})."
}

# --- MODULE 3: RESET NETWORK, AUDIO & BLUETOOTH ---
reset_services() {
    echo -e "\n${BOLD}${CYAN}=== [3] Resetting Network, Audio & Bluetooth ===${NC}"
    sudo -v

    echo "--> Restarting NetworkManager..."
    sudo systemctl restart NetworkManager

    echo "--> Restarting PipeWire / PulseAudio user sound services..."
    systemctl --user restart pipewire pipewire-pulse wireplumber 2>/dev/null || pulseaudio -k 2>/dev/null || true

    if systemctl list-unit-files | grep -q "^bluetooth.service"; then
        echo "--> Restarting Bluetooth service..."
        sudo systemctl restart bluetooth
    fi

    echo -e "${GREEN}Core hardware services restarted!${NC}"
}

# --- MODULE 4: SYSTEM & HARDWARE HEALTH REPORT ---
health_report() {
    echo -e "\n${BOLD}${CYAN}=== [4] System & Hardware Health Report ===${NC}"
    sudo -v

    echo -e "\n${YELLOW}--- Disk Usage ---${NC}"
    df -h / /home 2>/dev/null | uniq

    echo -e "\n${YELLOW}--- Memory & Swap ---${NC}"
    free -h

    echo -e "\n${YELLOW}--- Failed Systemd Services ---${NC}"
    FAILED=$(systemctl --failed --no-legend)
    if [ -z "$FAILED" ]; then
        echo -e "${GREEN}None! All system services are running properly.${NC}"
    else
        echo -e "${RED}$FAILED${NC}"
    fi

    echo -e "\n${YELLOW}--- Active GPU & Driver ---${NC}"
    lspci -k | grep -EA3 'VGA|3D|Display' || echo "No GPU info detected."

    echo -e "\n${YELLOW}--- Recent Critical Boot/Kernel Errors ---${NC}"
    ERRORS=$(sudo journalctl -p 3 -xb --no-pager -n 10)
    if [ -z "$ERRORS" ]; then
        echo -e "${GREEN}No critical errors logged in the current boot.${NC}"
    else
        echo "$ERRORS"
    fi
}

# --- MAIN MENU LOOP ---
while true; do
    print_banner
    echo -e "${BOLD}${CYAN}Select a Rescue Operation:${NC}"
    echo "  1) Fix Broken Packages & Stale APT Locks"
    echo "  2) Deep Disk Space Reclaimer (Logs, Snaps, Flatpak, Cache)"
    echo "  3) Reset Networking, Audio & Bluetooth Services"
    echo "  4) System & Hardware Health Diagnostic Report"
    echo "  5) Full Auto-Rescue (Run Everything Above)"
    echo "  6) Exit"
    echo ""
    read -p "Enter your choice [1-6]: " CHOICE

    case $CHOICE in
        1) fix_packages; pause_prompt ;;
        2) reclaim_space; pause_prompt ;;
        3) reset_services; pause_prompt ;;
        4) health_report; pause_prompt ;;
        5)
            fix_packages
            reclaim_space
            reset_services
            health_report
            echo -e "\n${GREEN}${BOLD}=== Full Auto-Rescue Complete! ===${NC}"
            pause_prompt
            ;;
        6)
            echo "Exiting Ultimate Ubuntu Rescue. Stay safe!"
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid option. Please enter 1-6.${NC}"
            sleep 1
            ;;
    esac
done
