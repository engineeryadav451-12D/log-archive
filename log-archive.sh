#!/bin/bash

# ─────────────────────────────────────────────
#  log-archive.sh — Log Archive Tool
#  Usage: ./log-archive.sh /path/to/logs
# ─────────────────────────────────────────────

# ── Step 1: Check if user gave input ──────────
if [ -z "$1" ]; then
  echo ""
  echo "ERROR: No directory provided!"
  echo "Usage: ./log-archive.sh /path/to/logs"
  echo ""
  exit 1
fi

LOG_DIR="$1"

# Check if directory exists
if [ ! -d "$LOG_DIR" ]; then
  echo ""
  echo "ERROR: Directory '$LOG_DIR' does not exist!"
  echo ""
  exit 1
fi

# ── Step 2: Set up variables ──────────────────
DATE=$(date '+%Y%m%d_%H%M%S')
ARCHIVE_DIR="/tmp/log-archives"
ARCHIVE_NAME="logs_archive_${DATE}.tar.gz"
ARCHIVE_PATH="${ARCHIVE_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${ARCHIVE_DIR}/archive_log.txt"

# ── Step 3: Create archive directory ──────────
if [ ! -d "$ARCHIVE_DIR" ]; then
  mkdir -p "$ARCHIVE_DIR"
  echo "Created archive directory: $ARCHIVE_DIR"
fi

# ── Step 4: Print header ──────────────────────
echo ""
echo "========================================"
echo "         LOG ARCHIVE TOOL"
echo "========================================"
echo ""
echo "Compressing logs from : $LOG_DIR"
echo "Archive name          : $ARCHIVE_NAME"
echo "Saving to             : $ARCHIVE_DIR"
echo ""

# ── Step 5: Compress the logs ─────────────────
tar -czf "$ARCHIVE_PATH" -C "$LOG_DIR" . 2>/dev/null

if [ $? -eq 0 ]; then
  echo "Logs compressed successfully!"
else
  echo "Compression failed!"
  exit 1
fi

# ── Step 6: Show archive size ─────────────────
ARCHIVE_SIZE=$(du -sh "$ARCHIVE_PATH" | cut -f1)
echo "Archive size          : $ARCHIVE_SIZE"

# ── Step 7: Write to activity log ─────────────
echo "----------------------------------------" >> "$LOG_FILE"
echo "Date       : $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
echo "Source     : $LOG_DIR"                      >> "$LOG_FILE"
echo "Archive    : $ARCHIVE_NAME"                 >> "$LOG_FILE"
echo "Size       : $ARCHIVE_SIZE"                 >> "$LOG_FILE"
echo "Status     : SUCCESS"                       >> "$LOG_FILE"
echo "----------------------------------------" >> "$LOG_FILE"

echo "Activity recorded in  : $LOG_FILE"

# ── Step 8: Final summary ─────────────────────
echo ""
echo "========================================"
echo "          ARCHIVE COMPLETE"
echo "========================================"
echo "Source Dir  : $LOG_DIR"
echo "Archive     : $ARCHIVE_PATH"
echo "Size        : $ARCHIVE_SIZE"
echo "Timestamp   : $DATE"
echo "========================================"
echo ""
