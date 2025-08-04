#!/bin/bash
source /home/aayushjoshi/projects/text-extractor/.venv/bin/activate
img_path="/tmp/screen-ocr-$(date +%s).png"
grim -g "$(slurp)" "$img_path"
python3 /home/aayushjoshi/projects/text-extractor/main.py "$img_path" | wl-copy
rm "$img_path"
deactivate


