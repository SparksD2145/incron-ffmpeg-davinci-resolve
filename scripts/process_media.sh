#!/bin/bash

filename="$1"
extension_raw="${filename##*.}"
extension="${extension_raw,,}"  # convert to lowercase

OUTPUT_DIR="/output"
OUTPUT_FILE_NO_EXTENSION="${OUTPUT_DIR}/$(basename "${filename%.*}")"

# Convert videos
if [[ 
    "$extension" == "mp4" ||
    "$extension" == "avi" ||
    "$extension" == "webm" ||
    "$extension" == "mkv" 
    ]]; then
        output_file="$OUTPUT_FILE_NO_EXTENSION.mov"
        ffmpeg -i "$filename" -c:v dnxhd -profile:v dnxhr_hq -pix_fmt yuv422p -c:a alac "$output_file"
        echo "Converted $filename to $output_file"

# Convert photos
elif [[ 
    "$extension" == "heic" ||
    "$extension" == "jpg" ||
    "$extension" == "jpeg" ||
    "$extension" == "webp"
    ]]; then
        output_file="$OUTPUT_FILE_NO_EXTENSION.png"
        convert "$filename" "$output_file"
        echo "Converted $filename to $output_file"

else
    echo "Unsupported file format: $extension"
fi