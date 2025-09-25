#!/bin/bash

# Batch Image Download Script for Edisto Beach Brochure
# This script reads the image-requirements.json file and downloads all images with URLs

echo "🏖️  Edisto Beach Image Downloader"
echo "=================================="

# Check if image-requirements.json exists
if [ ! -f "image-requirements.json" ]; then
    echo "❌ Error: image-requirements.json not found"
    exit 1
fi

# Create images directory if it doesn't exist
mkdir -p images

# Counter for downloaded images
downloaded=0
skipped=0

# Read JSON and download images
echo "📥 Downloading images..."

# Extract image data using basic text processing (works without jq)
# Note: This is a simplified approach - in production you'd want to use jq for JSON parsing

grep -E '"filename"|"url"' image-requirements.json | while read -r line; do
    if [[ $line == *'"filename"'* ]]; then
        filename=$(echo "$line" | sed 's/.*"filename": *"\([^"]*\)".*/\1/')
        read -r url_line
        url=$(echo "$url_line" | sed 's/.*"url": *"\([^"]*\)".*/\1/')

        if [ "$url" != "" ] && [ "$url" != "null" ]; then
            echo "  📸 Downloading: $filename"
            if curl -L -f -s -o "images/$filename" "$url"; then
                echo "    ✅ Success: $filename"
                ((downloaded++))
            else
                echo "    ❌ Failed: $filename"
            fi
        else
            echo "  ⏭️  Skipping: $filename (no URL provided)"
            ((skipped++))
        fi
    fi
done

echo ""
echo "📊 Download Summary:"
echo "   ✅ Downloaded: $downloaded images"
echo "   ⏭️  Skipped: $skipped images"
echo ""

if [ $downloaded -gt 0 ]; then
    echo "🔄 Now updating HTML with local image paths..."
    echo "   Run: bash update-html-images.sh"
else
    echo "ℹ️  No images were downloaded. Add URLs to image-requirements.json first."
fi

echo ""
echo "📁 Images saved to: ./images/"
ls -la images/ 2>/dev/null | grep -v "^total" | sed 's/^/   /'