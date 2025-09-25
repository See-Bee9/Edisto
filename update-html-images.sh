#!/bin/bash

# HTML Image Path Update Script
# This script replaces placeholder URLs with local image paths in index.html

echo "🔄 HTML Image Path Updater"
echo "========================="

# Check if files exist
if [ ! -f "image-requirements.json" ]; then
    echo "❌ Error: image-requirements.json not found"
    exit 1
fi

if [ ! -f "index.html" ]; then
    echo "❌ Error: index.html not found"
    exit 1
fi

# Create backup of original HTML
cp index.html index.html.backup
echo "💾 Created backup: index.html.backup"

updated=0

# Process each image in the requirements file
echo "🔄 Updating image paths in HTML..."

# Extract placeholder URLs and filenames, then update HTML
grep -E '"currentPlaceholder"|"filename"' image-requirements.json | while read -r line; do
    if [[ $line == *'"filename"'* ]]; then
        filename=$(echo "$line" | sed 's/.*"filename": *"\([^"]*\)".*/\1/')
        read -r placeholder_line
        placeholder_url=$(echo "$placeholder_line" | sed 's/.*"currentPlaceholder": *"\([^"]*\)".*/\1/')

        # Check if the image file exists
        if [ -f "images/$filename" ]; then
            # Replace placeholder URL with local path in HTML
            # Escape special characters for sed
            escaped_placeholder=$(echo "$placeholder_url" | sed 's/[[\.*^$()+?{|]/\\&/g')
            local_path="images/$filename"

            echo "  🔗 Updating: $filename"

            # Update the HTML file (create a new temp file to avoid issues with in-place editing)
            sed "s|$escaped_placeholder|$local_path|g" index.html > index.html.tmp && mv index.html.tmp index.html

            ((updated++))
        else
            echo "  ⏭️  Skipping: $filename (file not found in images/)"
        fi
    fi
done

echo ""
echo "📊 Update Summary:"
echo "   🔄 Updated: $updated image paths"
echo "   💾 Original saved as: index.html.backup"
echo ""

if [ $updated -gt 0 ]; then
    echo "✅ HTML updated successfully!"
    echo "🌐 Your brochure now uses local images"
else
    echo "ℹ️  No images were updated. Make sure images are downloaded first."
fi

echo ""
echo "🚀 To view your brochure:"
echo "   Open index.html in your web browser"
echo "   Or run: python -m http.server 8000 (then visit http://localhost:8000)"