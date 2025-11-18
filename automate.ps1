<#Windows Instructions to automate this:
Open "Task Scheduler"

On the right, click Create Basic Task.

Name: "Open Weekly Tabs" -> Next.

Trigger: Select Weekly -> Next.

Days: Choose your Start date, set "Recur every 1 weeks", and check the box for the day you want (e.g., Monday) -> Next.

Action: Start a program -> Next.

Program/script: Type powershell.exe

Add arguments: Copy and paste the line below (replace the path with where you actually saved your script): -ExecutionPolicy Bypass -File "C:\Users\YOURNAME\Documents\WeeklyTabs.ps1" (Note: The -ExecutionPolicy Bypass ensures it runs even if your strict security settings usually block scripts).

Click Next -> Finish.
#>
#Copy and paste the following into a file and save as ".ps1" to run in powershell:

# --- WINDOWS CONFIGURATION --- 
$LogFile = "$HOME\Documents\WeeklyTabsLog.txt"
$DelaySeconds = 5
$urls = @(
    "https://mail.google.com"
    "https://github.com"
    "https://www.wikipedia.org/"
)

# --- 1. NOTIFICATION ---
# Create a popup that stays on screen for $DelaySeconds then auto-closes
$wshell = New-Object -ComObject Wscript.Shell
# Arguments: Text, TimeToWait, Title, Type (64=Information Icon)
$wshell.Popup("Your weekly dashboard tabs are opening in $DelaySeconds seconds...", $DelaySeconds, "Weekly Automation", 64)

# --- 2. OPEN URLS ---
foreach($url in $urls)
{
    Start-Process chrome.exe $url
}

# --- 3. LOGGING ---
# Get current timestamp
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$logEntry = "$timestamp - SUCCESS - Opened $($urls.Count) tabs."

# Append to log file
Add-Content -Path $LogFile -Value $logEntry

