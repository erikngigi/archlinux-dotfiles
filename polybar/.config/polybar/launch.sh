#!/usr/bin/env bash

killall -q polybar
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 0.2; done

[ -f "$HOME/.fehbg" ] && sh "$HOME/.fehbg"

connected=$(xrandr -q | awk '/ connected/ {print $1}')

for pair in "DP-1:eric-1" "DP-2:eric-2" "HDMI-1:eric-3"; do
  mon=${pair%%:*}
  bar=${pair##*:}
  if grep -qx "$mon" <<<"$connected"; then
    polybar "$bar" 2>&1 | tee -a "/tmp/polybar-$bar.log" &
    disown
  fi
done
