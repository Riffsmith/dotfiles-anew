#!/bin/sh

player=$(playerctl -l 2>/dev/null | head -n1)
[ -z "$player" ] && exit 0

class=$(playerctl metadata --format '{{lc(status)}}' 2>/dev/null)
icon=""

if [ "$class" = "playing" ]; then
  artist=$(playerctl metadata --format '{{artist}}' 2>/dev/null)
  title=$(playerctl metadata --format '{{title}}' 2>/dev/null)
  if [ -n "$artist" ]; then
    info="$artist - $title"
  else
    info="$title"
  fi
  if [ ${#info} -gt 40 ]; then
    info=$(echo "$info" | cut -c1-40)"..."
  fi
  text=$info" "$icon
elif [ "$class" = "paused" ]; then
  text=$icon
elif [ "$class" = "stopped" ]; then
  text=""
fi

# strip characters that would break the JSON waybar parses
text=$(echo "$text" | tr -d '"\\')

echo "{\"text\":\""$text"\", \"class\":\""$class"\", \"alt\":\""$player"\"}"
