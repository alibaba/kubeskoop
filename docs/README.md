# Refer: [kubeskoop.io](https://kubeskoop.io/)

## Publishing container images

The build workflow publishes the agent and controller for linux/amd64 and
linux/arm64 under `ghcr.io/alibaba/kubeskoop`. Pull requests build both images.
PR builds fall back to the same builder tag on Docker Hub when the GHCR builder
is unavailable. Pushes to main and version tags publish using the GHCR builder.

For the initial cutover, a maintainer can run `docker login ghcr.io` and
`bash .github/scripts/sync-ghcr-images.sh` from this checkout to populate the
KubeSkoop builder and historical release tags ahead of the first publishing build.
The script requires skopeo and a GHCR account with package write access. Set the
new packages to public and verify anonymous pulls before publishing the updated
charts. The first publishing build also runs the same sync.
