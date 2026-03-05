#!/bin/bash
# Alchemy Lab: The Handshake Protocol (CEO Polling Script)
# Runs via cron every 5 minutes to sweep agent STATUS.md files and compile a CEO report.

LAB="$HOME/.openclaw/workspace/alchemy-lab"
LOG="$LAB/tasks/CEO_REPORT.md"

echo "# CEO Daily Briefing - $(date)" > $LOG
echo "" >> $LOG

for agent in bilal sage buzz scholar; do
    if [ -f "$LAB/agents/$agent/STATUS.md" ]; then
        echo "## Status: $agent" >> $LOG
        cat "$LAB/agents/$agent/STATUS.md" >> $LOG
        echo "" >> $LOG
    fi
done

echo "Report generated successfully."
