#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title UxPlay: Start or Stop
# @raycast.mode silent
# @raycast.packageName UxPlay
#
# Optional parameters:
# @raycast.icon 📺
# @raycast.argument1 { "type": "text", "placeholder": "start | stop" }

if [[ "$1" == "start" ]]; then
  /usr/local/bin/uxplay -vsync no &
  echo "UxPlay started"
elif [[ "$1" == "stop" ]]; then
  pkill uxplay && echo "UxPlay stopped" || echo "UxPlay was not running"
else
  echo "Use: start | stop"
fi
