#!/opt/homebrew/bin/fish

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title z directory jumping
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 📂
# @raycast.argument1 { "type": "text", "placeholder": "directory" }
# @raycast.packageName Dev

# Documentation:
# @raycast.description z integration
# @raycast.author Leopold Stenger

z $1
open -a iterm .
