-- Short script to read what's on the clipboard at a reasonable rate.
-- Slow it down by holding down the option key on start-up.
-- Speed it up with the command key.

# First set the delay speek between paragraphs
set pause to 0.1

tell application "Finder"
	set theText to the clipboard
	repeat with p in paragraphs of theText
		if ((count of p) = 0) then set p to "null"
		say p speaking rate 50
		delay pause
	end repeat
end tell

