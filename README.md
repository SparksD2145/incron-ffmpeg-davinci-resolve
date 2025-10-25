# Media Auto-converter for Davinci-Resolve (via Docker)

This container image is intended for the ingestion and conversion of media from incompatible codecs to more suitable ones for Davinci Resolve.
It utilizes `incron` (a daemon which watches file/folder modifications and performs scripted tasks on activation), as well as `ffmpeg` and `imagemagick` to perform media conversions.

Simply, it watches the `/input` folder for any new media files created within and then fires off a task to convert each file to a Davinci Resolve compatible file, and sends that file to `/output`. You can then, for example, use this image in tandem with a `samba` or `nfs` share to make the service available across you network.

### Usage

```bash
# Pull the latest image
docker pull registry.iwrite.software/sparks/incron-ffmpeg-davinci-resolve:latest

# Run the image temporarily
docker run -it --rm \
    -v /path/to/input:/input \
    -v /path/to/output:/output \
    --name 'dr-autoconverter' \
    registry.iwrite.software/sparks/incron-ffmpeg-davinci-resolve:latest-build
```
