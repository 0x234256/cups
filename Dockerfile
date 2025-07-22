# Define ARG after FROM to make it available in the build stage
FROM anujdatar/cups:latest
ARG HP_VERSION=3.22.10

# Metadata
LABEL maintainer="docker"

# Copy the plugin file to the image
COPY plugin/hplip-${HP_VERSION}-plugin.run /plugin/hplip-${HP_VERSION}-plugin.run

# Run the plugin installer
RUN yes | /plugin/hplip-${HP_VERSION}-plugin.run -- -i

# Optional: Uncomment if you need a custom entrypoint
# ENTRYPOINT ["docker-entrypoint.sh"]
