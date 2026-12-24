# Custom Alpine Linux Docker Image

A custom Docker image based on `alpine:latest` (mirrored) with development and networking tools pre-installed (vim, nmap, cri-tools, etc.).

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) installed and running
- GitHub account with access to GitHub Container Registry (GHCR)
- A [GitHub Personal Access Token](https://github.com/settings/tokens) with `write:packages` and `read:packages` permissions

## Setup

1. **Clone this repository:**
   ```bash
   git clone https://github.com/your-username/docker-archlinux.git
   cd docker-archlinux
   ```

2. **Configure environment variables:**
   ```bash
   cp sample.env .env
   # Edit .env with your GitHub username and desired settings
   ```

3. **Login to GitHub Container Registry:**
   ```bash
   docker login ghcr.io -u your-github-username
   # Enter your GitHub Personal Access Token when prompted
   ```

## Usage

### Building Locally

To build the image locally:
```bash
docker build -t custom-archlinux .
```

### Building and Pushing to GHCR

Use the provided script to build and push:
```bash
# The script automatically loads variables from .env
./build.sh
```

Example workflow:
```bash
cp sample.env .env
# Edit .env with your GitHub username
./build.sh
```

### Multi-Platform Builds (Multi-Arch)

`build.sh` now supports multi-platform builds using Docker Buildx (default: linux/amd64,linux/arm64,linux/arm/v7).

**One-time setup:**
```bash
docker buildx create --use
```

**Customize:**
- Add `PLATFORMS=linux/amd64,linux/arm64` to `.env`
- Run `./build.sh`

Pushes a multi-arch manifest to GHCR.

### Publishing with GitHub Actions

Pushes to `main` build the same multi-arch image (`linux/amd64`, `linux/arm64`) and publish it to `ghcr.io/<owner>/<repo>`. The workflow tags `latest` and `sha-<short>`. It logs in with the built-in `GITHUB_TOKEN`, so no personal access token is required.

You can also run **Publish image** by hand from the Actions tab.

The first publish creates the package. Open the package settings and set it to public if you want pulls without authentication.

### Running the Container

```bash
# Run interactively
docker run -it custom-archlinux

# Or from GHCR
docker run -it ghcr.io/your-username/docker-archlinux:latest
```

## Environment Variables

Configure these in your `.env` file:

- `USERNAME` - Your GitHub username
- `REPO` - Repository name for the image (default: docker-archlinux)
- `TAG` - Image tag (default: latest)

## Customization

### Adding More Packages

Edit the `Dockerfile` to include additional packages:

```dockerfile
RUN apk add vim nmap cri-tools which usbutils your-package-here
```

### Changing Base Image

Modify the `FROM` line in `Dockerfile` if you want a different base image.

## Troubleshooting

### Authentication Issues

- Ensure your GitHub Personal Access Token has the correct permissions
- Verify you're logged in: `docker login ghcr.io -u your-username`

### Build Failures

- Check that all required packages exist in Arch Linux repositories
- Ensure you have a stable internet connection for package downloads

### Permission Denied

- Make sure the `build.sh` script is executable: `chmod +x build.sh`

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test your changes
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.
