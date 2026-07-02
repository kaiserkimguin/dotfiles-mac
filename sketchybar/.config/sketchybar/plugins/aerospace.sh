#!/bin/bash

if [ "$1" = "$FOCUSED_WORKSPACE" ]; then
  sketchybar --set "$NAME" \
    background.drawing=on \
    background.color=0xffe1a127 \
    background.height=24 \
    background.corner_radius=4 \
    label.color=0xff000000
else
  sketchybar --set "$NAME" \
    background.drawing=off \
    label.color=0xffffffff
fi
