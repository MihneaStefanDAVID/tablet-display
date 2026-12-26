-- Tablet Display: toggle the Sunshine virtual extended display.
-- Runs sunshine-vd inside Terminal so it keeps Terminal's Screen Recording / Accessibility permissions.
set vd to (POSIX path of (path to home folder)) & ".local/bin/sunshine-vd"
set isRunning to (do shell script "pgrep -f '/.local/bin/sunshine-vd' >/dev/null && echo yes || echo no")

if isRunning is "yes" then
	set r to display dialog "The tablet display is ON." & return & return & "Stop it and remove the virtual screen?" buttons {"Keep Running", "Stop"} default button "Stop" with title "Tablet Display" with icon note
	if button returned of r is "Stop" then
		do shell script "pkill -INT -f '/.local/bin/sunshine-vd'; sleep 2"
		display notification "Virtual display removed." with title "Tablet Display"
	end if
else
	tell application "Terminal"
		do script "clear; echo 'Tablet display starting. Open Moonlight on the tablet -> Desktop.'; echo 'Press Ctrl+C here to stop.'; echo; " & quoted form of vd & " --ci --width 1920 --height 1200; exit"
		activate
	end tell
end if

