FROM jrottenberg/ffmpeg:7.1-ubuntu2404 AS base
LABEL maintainer="Thomas Ibarra <hello@iwrite.software>"

# install necessary video and image conversion tools
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    incron \ 
    imagemagick \
    && apt-get clean

# Make media directories and set as volumes
RUN mkdir -p /input /output
VOLUME /input
VOLUME /output

# Include scripts
RUN mkdir -p /scripts/
ADD ./scripts/* /scripts/
RUN chmod +x /scripts/*.sh

# Add default incrontab
ADD ./incrontab /incrontab
RUN echo "root" > /etc/incron.allow

# Add entrypoint script
ADD ./entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]

# Dont run additional commands
CMD ["tail", "-f", "/dev/null"]