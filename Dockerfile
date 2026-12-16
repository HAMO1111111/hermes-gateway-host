# Hermes Agent Telegram gateway, packaged for a long-lived host.
# Base image: the project's official published image (s6-supervised).
FROM nousresearch/hermes-agent:stable

# Non-secret agent configuration only. Secrets arrive as environment
# variables from the host; nothing secret lives in this image.
COPY config.yaml /opt/data/config.yaml
RUN chown 10000:10000 /opt/data/config.yaml && chmod 600 /opt/data/config.yaml

# Foreground gateway; the image supervises it with s6.
CMD ["gateway", "run"]
