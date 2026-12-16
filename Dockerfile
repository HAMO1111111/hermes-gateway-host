# Hermes Agent Telegram gateway, packaged for a long-lived host.
# Base image: the project's official published image (s6-supervised).
FROM nousresearch/hermes-agent:stable

# Non-secret agent configuration only. Secrets arrive as environment
# variables from the host; nothing secret lives in this image.
COPY config.yaml /opt/data/config.yaml
RUN chown 10000:10000 /opt/data/config.yaml && chmod 600 /opt/data/config.yaml

# The gateway reads platform credentials from $HERMES_HOME/.env, so write that
# file from the host's environment variables at boot, then start the gateway
# through the image's own entrypoint (keeps s6 supervision intact).
COPY start.sh /opt/start.sh
RUN chmod 755 /opt/start.sh
ENTRYPOINT ["/opt/start.sh"]
