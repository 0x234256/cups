FROM ydkn/cups:latest-arm64v8
LABEL maintainer="docker"

COPY plugin/hplip-3.18.12-plugin.run /plugin/hplip-3.18.12-plugin.run
RUN yes | /plugin/hplip-3.18.12-plugin.run -- -i
# ENTRYPOINT [ "docker-entrypoint.sh" ]

