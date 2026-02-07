#!/bin/bash

##### Developed by Amin Nezampour (aminnez.com) #####

# Configuration and Defaults
TIMEOUT=5
TEMP_RESULTS=$(mktemp)
USER_AGENT="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

# Cleanup on exit
trap "rm -f $TEMP_RESULTS" EXIT

# Standard Test Files per Distro
declare -A TEST_FILES
TEST_FILES["Ubuntu"]="dists/jammy/main/binary-amd64/Packages.gz" # ~1.3MB
TEST_FILES["Debian"]="dists/bookworm/main/binary-amd64/Packages.gz" # ~1.3MB
TEST_FILES["Alpine"]="v3.23/main/x86_64/alsa-utils-1.2.14-r4.apk" # ~1.2MB
TEST_FILES["CentOS"]="8/storage/x86_64/ceph-pacific/Packages/a/abseil-cpp-devel-20210324.2-2.1.el8.x86_64.rpm" # ~600KB
TEST_FILES["Fedora"]="linux/releases/43/Everything/x86_64/os/EFI/BOOT/mmx64.efi" # ~800KB
TEST_FILES["Arch"]="core/os/x86_64/core.db"

# Function to get mirrors for a distro
get_mirrors() {
    local distro=$1
    local distro_path=$(echo "$distro" | tr '[:upper:]' '[:lower:]')
    
    # 1. Read Distro specific file if exists
    if [ -f "mirrors_$distro.txt" ]; then
        while IFS= read -r line || [ -n "$line" ]; do
            [[ "$line" =~ ^#.*$ ]] && continue
            [[ -z "$line" ]] && continue
            echo "$line"
        done < "mirrors_$distro.txt"
    fi
}

# Distro Selection Menu
echo "========================================="
echo "   Linux Mirror Ranker - Speed Test"
echo "========================================="
echo "Select your distribution:"
echo "1) Ubuntu"
echo "2) Debian"
echo "3) Alpine"
echo "4) CentOS Stream"
echo "5) Fedora"
echo "6) Arch Linux"
echo "========================================="
read -p "Enter choice [1-6]: " choice

case $choice in
    1) DISTRO="Ubuntu" ;;
    2) DISTRO="Debian" ;;
    3) DISTRO="Alpine" ;;
    4) DISTRO="CentOS" ;;
    5) DISTRO="Fedora" ;;
    6) DISTRO="Arch" ;;
    *) echo "Invalid choice. Exiting."; exit 1 ;;
esac

FILE_TO_TEST="${TEST_FILES[$DISTRO]}"
echo "Selected Distro: $DISTRO"
echo "Test File: $FILE_TO_TEST"
echo "-----------------------------------------"

# Load Mirrors
mapfile -t CHECK_LIST < <(get_mirrors "$DISTRO")

# Fallback if no mirrors found
if [ ${#CHECK_LIST[@]} -eq 0 ]; then
    echo "Error: No mirrors found. Check 'mirrors_$DISTRO.txt'."
    exit 1
fi

echo "Testing ${#CHECK_LIST[@]} mirrors..."
printf "%-45s | %-12s | %-12s\n" "Mirror" "Latency" "Speed"
echo "--------------------------------------------------------------------------------"

for url in "${CHECK_LIST[@]}"; do
    # Cleanup URL
    url=${url%/}
    
    # Construct target URL
    target_url="$url/$FILE_TO_TEST"
    
    # Check accessibility (Head request)
    http_code=$(curl -A "$USER_AGENT" -s -o /dev/null -I -w "%{http_code}" --max-time 2 "$target_url")
    
    if [ "$http_code" != "200" ]; then
       echo "$url|FAILED|-|0" >> "$TEMP_RESULTS"
       continue
    fi

    # Speed Test
    output=$(curl -A "$USER_AGENT" -s -w "%{time_starttransfer}:%{speed_download}" -o /dev/null --max-time "$TIMEOUT" "$target_url")
    
    latency_s=$(echo "$output" | cut -d':' -f1)
    speed_bps=$(echo "$output" | cut -d':' -f2)

    # Validate output
    if [ -z "$latency_s" ] || [ -z "$speed_bps" ]; then
        echo "$url|FAILED|-|0" >> "$TEMP_RESULTS"
        continue
    fi
    
    # Calc
    latency_ms=$(awk -v lat="$latency_s" 'BEGIN {printf "%.0f", lat * 1000}')
    speed_mb=$(awk -v spd="$speed_bps" 'BEGIN {printf "%.2f", spd / 1048576}')
    
    echo "${url}|${latency_ms}|${speed_mb}|${speed_bps}" >> "$TEMP_RESULTS"
done

# Sort and Display
if [ -s "$TEMP_RESULTS" ]; then
    sort -t'|' -k4 -nr "$TEMP_RESULTS" | while IFS='|' read -r url lat speed raw; do
        if [ "$lat" == "FAILED" ]; then
             printf "%-45s | %-12s | %-12s\n" "${url}" "FAILED" "-"
        else
             printf "%-45s | %-12s ms | %-12s MB/s\n" "${url}" "${lat}" "${speed}"
        fi
    done
else
    echo "No working mirrors found for $DISTRO."
fi
echo "--------------------------------------------------------------------------------"
