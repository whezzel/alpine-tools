#!/bin/bash

# Build and push Docker image to GitHub Container Registry
# Requires .env file with USERNAME, REPO, and TAG variables
# Note: Ensure you are logged in to GHCR first with:
# docker login ghcr.io -u <username>

if [ ! -f ".env" ]; then
    echo "Error: .env file not found!"
    echo "Please copy sample.env to .env and fill in your GitHub username and settings:"
    echo "  cp sample.env .env"
    echo "  # Then edit .env with your values"
    exit 1
fi

# Load environment variables
source .env

# Validate required variables
if [ -z "$USERNAME" ] || [ -z "$REPO" ]; then
    echo "Error: USERNAME and REPO must be set in .env file"
    exit 1
fi

# Set default tag if not specified
TAG=${TAG:-latest}
PLATFORMS=${PLATFORMS:-linux/amd64,linux/arm64}

IMAGE_NAME="$USERNAME/$REPO:$TAG"
GHCR_IMAGE="ghcr.io/$IMAGE_NAME"

echo "Building multi-platform Docker image for platforms: $PLATFORMS..."

docker buildx build --platform "$PLATFORMS" -t "$GHCR_IMAGE" --push .

echo "Done! Multi-platform image pushed to $GHCR_IMAGE"
