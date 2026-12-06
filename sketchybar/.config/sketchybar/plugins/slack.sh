#!/bin/bash

# Get the Slack status label info
SLACK_INFO=$(lsappinfo info -only StatusLabel `lsappinfo find LSDisplayName=Slack`)

# Extract the count
COUNT=${SLACK_INFO:25:1}

# Set drawing property and label in sketchybar
if [ "$COUNT" = "\"" ]; then
  sketchybar --set slack drawing=off
else
  sketchybar --set slack drawing=on label="${COUNT}"
fi

