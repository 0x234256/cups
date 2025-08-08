# Define ARG after FROM to make it available in the build stage
FROM anujdatar/cups:latest

# Metadata
LABEL maintainer="docker"

# Set noninteractive to avoid prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get purge -y hplip && \
    apt-get autoremove -y

RUN apt-get update && \
    apt-get install -y \
        printer-driver-foo2zjs-common && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Optional: Uncomment if you need a custom entrypoint
# ENTRYPOINT ["docker-entrypoint.sh"]
