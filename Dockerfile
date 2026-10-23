ARG TALOSCTL_VERSION=v1.14.4
FROM ghcr.io/siderolabs/talosctl:${TALOSCTL_VERSION} AS talosctl
FROM alpine:latest
ENV CONTAINER_RUNTIME_ENDPOINT=unix:///host/run/containerd/containerd.sock

# Update package database and install required packages
RUN apk add age bash bind-tools cri-tools curl iptables nftables nmap ranger rsync tcpdump usbutils vim wget which

COPY --from=talosctl /talosctl /usr/local/bin/talosctl

# Set default command (optional, can be overridden)
CMD ["/bin/bash"]
