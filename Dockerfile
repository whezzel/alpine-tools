FROM harbor.whezzel.com/docker.io/alpine:latest

ENV CONTAINER_RUNTIME_ENDPOINT=unix:///host/run/containerd/containerd.sock

# Update package database and install required packages
RUN apk add bash cri-tools nmap ranger rsync usbutils vim wget which

# Set default command (optional, can be overridden)
CMD ["/bin/bash"]
