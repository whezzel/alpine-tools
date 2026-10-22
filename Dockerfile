FROM harbor.whezzel.com/docker.io/alpine:latest

ENV CONTAINER_RUNTIME_ENDPOINT=unix:///host/run/containerd/containerd.sock

# Update package database and install required packages
RUN apk add age bash bind-tools cri-tools curl iptables nftables nmap ranger rsync tcpdump usbutils vim wget which

# Set default command (optional, can be overridden)
CMD ["/bin/bash"]
