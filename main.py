import sys
import pytesseract
from PIL import Image

if len(sys.argv) != 2:
    print("Usage: python3 ocr_clip.py /path/to/image.png")
    sys.exit(1)

image_path = sys.argv[1]
text = pytesseract.image_to_string(Image.open(image_path))
print(text)