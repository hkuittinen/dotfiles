#!/bin/sh
# Run by kanshi when an external monitor is plugged in.
# Keeps the monitor's native resolution (the mode Sway picked on connect)
# and switches to the highest refresh rate available at that resolution.

swaymsg -t get_outputs | jq -r '
  .[]
  | select(.name != "eDP-1" and .active)
  | .name as $name
  | .current_mode as $cur
  | [.modes[] | select(.width == $cur.width and .height == $cur.height)]
  | max_by(.refresh)
  # Skip if already at the best mode, so re-runs cause no output changes.
  | select(.refresh != $cur.refresh)
  | "\($name) \(.width)x\(.height)@\(.refresh / 1000)Hz"
' | while read -r name mode; do
  swaymsg output "$name" mode "$mode"
done
