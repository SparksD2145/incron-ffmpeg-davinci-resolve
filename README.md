# Media autoconverter for Davinci-Resolve (via Docker)

This container image is intended for the ingestion and conversion of media from incompatible codecs to more suitable ones for Davinci Resolve.

| Mountpoint | Purpose                                           |
| ---------- | ------------------------------------------------- |
| `/input`   | Ingestion folder, receives files to be converted. |

## Usage

```bash
# Pull the latest image
docker pull registry.iwrite.software/sparks/incron-ffmpeg-davinci-resolve:latest

# Run the image
docker run \
    -v /path/to/input:/input \
    -v /path/to/output:/output \
    --name 'dr-autoconverter' \
    registry.iwrite.software/sparks/incron-ffmpeg-davinci-resolve:latest-build
```
