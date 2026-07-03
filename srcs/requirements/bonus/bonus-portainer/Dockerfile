FROM debian:bookworm

RUN apt update && apt install -y curl ca-certificates tar file && \
    mkdir -p /opt/portainer && \
    curl -L https://github.com/portainer/portainer/releases/download/2.39.1/portainer-2.39.1-linux-amd64.tar.gz \
    -o /tmp/portainer.tar.gz && \
    file /tmp/portainer.tar.gz | grep -q "gzip compressed data" && \
    tar -xzf /tmp/portainer.tar.gz -C /opt/portainer --strip-components=1 && \
    rm /tmp/portainer.tar.gz

EXPOSE 9443
EXPOSE 9000

CMD ["/opt/portainer/portainer"]
