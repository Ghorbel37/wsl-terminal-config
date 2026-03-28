###################################
# Run fastfetch once per day
# --- Fastfetch daily toggle ---
# Set to "true" to enable once-per-day behavior
# Set to "false" to run fastfetch every terminal launch
FASTFETCH_DAILY_ENABLED="false"

if command -v fastfetch >/dev/null 2>&1; then
    # If daily mode is on:
    if [[ "$FASTFETCH_DAILY_ENABLED" == "true" ]]; then
        FASTFETCH_LASTRUN_FILE="$HOME/.cache/fastfetch-last-run"
        TODAY=$(date +%Y-%m-%d)

        if [[ ! -f "$FASTFETCH_LASTRUN_FILE" || "$(cat "$FASTFETCH_LASTRUN_FILE")" != "$TODAY" ]]; then
            fastfetch
            echo "$TODAY" > "$FASTFETCH_LASTRUN_FILE"
        fi

    else
        # Daily mode disabled → run always
        fastfetch
    fi
fi
###################################

# time format in history
HISTTIMEFORMAT="%F %T "

eval "$(starship init bash)"
