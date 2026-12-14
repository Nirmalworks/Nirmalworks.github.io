#!/usr/bin/env bash
# Replace a front-page loop with a clip from your own demo video.
# Usage:  ./make_thumbs.sh <name> <video file> [start seconds] [length seconds] [speed-up]
# names:  mosaic | msec | coordination | inspection | heating | acc
# e.g.    ./make_thumbs.sh mosaic ~/Downloads/mosaic_demo.mp4 42 10 2
# Needs ffmpeg (macOS: brew install ffmpeg).
set -e
cd "$(dirname "$0")"
name=$1; in=$2; ss=${3:-0}; t=${4:-10}; sp=${5:-1}
out=assets/thumbs
enc=(-an -c:v libx264 -preset slow -crf 24 -pix_fmt yuv420p -movflags +faststart)
if [ "$name" = "coordination" ]; then
  # demo clip on top, the report's result plots underneath
  ffmpeg -y -ss "$ss" -t "$t" -i "$in" -i "$out/coordination-results.png" -filter_complex \
    "[0:v]setpts=PTS/$sp,fps=24,scale=640:318:force_original_aspect_ratio=increase,crop=640:318[top];[top][1:v]vstack=inputs=2" \
    "${enc[@]}" "$out/$name.mp4"
else
  ffmpeg -y -ss "$ss" -t "$t" -i "$in" -vf \
    "setpts=PTS/$sp,fps=24,scale=640:480:force_original_aspect_ratio=increase,crop=640:480" \
    "${enc[@]}" "$out/$name.mp4"
fi
ffmpeg -y -loglevel error -i "$out/$name.mp4" -frames:v 1 -q:v 3 "$out/$name.jpg"
echo "wrote $out/$name.mp4"
