#!/bin/bash

# Logging configuration

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
LOG_FILE="$PROJECT_DIR/logs/system-check.log"

mkdir -p "$(dirname "$LOG_FILE")"

exec > >(tee -a "$LOG_FILE") 2>&1

echo "Log started: $(date)"
echo ""

# SystemCheck - cross-platform system monitoring

echo "================================"
echo "          SYSTEM CHECK"
echo "================================"

OS=$(uname -s)

echo ""
echo "SYSTEM INFORMATION"
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "OS: $OS"
echo "Architecture: $(uname -m)"

echo ""
echo "SYSTEM UPTIME"
uptime

echo ""
echo "DISK USAGE"

if [[ "$OS" == "Darwin" ]]; then
    df -h /
elif [[ "$OS" == "Linux" ]]; then
    df -h /
else
    echo "Unsupported operating system"
    exit 1
fi


echo ""
echo "MEMORY CHECK"

if [[ "$OS" == "Darwin" ]]; then
    MEMORY_FREE=$(memory_pressure | awk '/System-wide memory free percentage/ {
        gsub("%", "", $5)
        print $5
    }')

    echo "Memory free indicator: ${MEMORY_FREE}%"

elif [[ "$OS" == "Linux" ]]; then
    MEMORY_FREE=$(awk '
        /MemTotal:/ {total=$2}
        /MemAvailable:/ {available=$2}
        END {
            if (total > 0) {
                printf "%d", available * 100 / total
            }
        }
    ' /proc/meminfo)

    echo "Available memory: ${MEMORY_FREE}%"
fi

if [[ -n "$MEMORY_FREE" ]]; then
    if [[ "$MEMORY_FREE" -lt 20 ]]; then
        echo "WARNING: Low available memory!"
    else
        echo "OK: Memory status is normal."
    fi
else
    echo "WARNING: Could not determine memory status."
fi

echo ""
echo "DISK SPACE CHECK"

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%",""); print $5}')

echo "Disk usage: ${DISK_USAGE}%"

if [[ "$DISK_USAGE" -ge 80 ]]; then
    echo "WARNING: Disk space is running low!"
else
    echo "OK: Disk space is sufficient."
fi

echo ""
echo "MEMORY STATUS"

if [[ "$OS" == "Darwin" ]]; then
    memory_pressure
elif [[ "$OS" == "Linux" ]]; then
    free -h
fi

echo ""
echo "================================"
echo "       CHECK COMPLETED"
echo "================================"
