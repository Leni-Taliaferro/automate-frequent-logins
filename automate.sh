<# Remove this line for MacOs

#-MacOS CONFIGURATION
#do some kind of wonky MacOs scheduling if you want scheduling, IDK it's been a minute. 

#Copy and paste the following into a file:
#!/bin/zsh

# --- CONFIGURATION ---
LOG_FILE="$HOME/Documents/WeeklyTabsLog.txt"
DELAY_SECONDS=5
## TODO: Insert your own URLS
URLS=(
    "https://mail.google.com"
    "https://github.com"
    "https://www.wikipedia.org/"
)

# --- 1. NOTIFICATION ---
# Display a temporary macOS notification (using the native 'osascript' tool)
/usr/bin/osascript -e "display notification \"Opening ${#URLS[*]} weekly tabs in $DELAY_SECONDS seconds...\" with title \"Weekly Dashboard Run\""

# --- 2. DELAY ---
sleep $DELAY_SECONDS

# --- 3. OPEN URLS ---
for url in "${URLS[@]}"; do
    # 'open -a' specifies the application (Chrome) to open the URL
    open -a "Google Chrome" "$url"
done

# --- 4. LOGGING ---
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
echo "$TIMESTAMP - SUCCESS - Opened ${#URLS[*]} tabs." >> "$LOG_FILE"
