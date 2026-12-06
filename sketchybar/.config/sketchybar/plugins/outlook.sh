#!/bin/bash

# Use AppleScript to query the local Outlook client for unread messages
UNREAD_COUNT=$(osascript -e '
  tell application "Microsoft Outlook"
    if it is not running then return 0

    set unreadTotal to 0
    repeat with topNode in navigation nodes of main window 1
      set topTitle to title of topNode
      if topTitle is not missing value and topTitle is not "Favorites" and topTitle is not "Saved Searches" then
        repeat with childNode in navigation nodes of topNode
          if title of childNode is "Inbox" then
            set unreadTotal to unreadTotal + (badge count of childNode)
          end if
        end repeat
      end if
    end repeat

    return unreadTotal
  end tell' 2>/dev/null)

# Default to 0 if the query fails or application is closed
case "$UNREAD_COUNT" in
  ""|*[!0-9]*)
    UNREAD_COUNT=0
    ;;
esac

# Hide the widget if there are 0 unread messages, otherwise display it
if [ "$UNREAD_COUNT" -gt 0 ]; then
  sketchybar --set "$NAME" label="$UNREAD_COUNT" drawing=on
else
  sketchybar --set "$NAME" label="" drawing=off
fi


