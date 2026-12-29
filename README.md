# Scryer with python3 and ffmpeg

A derived container image based on the upstream
[Scryer](https://github.com/scryer-media/scryer) image, tracking its
`24-latest` tag (the 0.24.x release line), with `python3` and `ffmpeg`
installed if they are not already present upstream.

The upstream image is Alpine-based and ships neither tool, which matters
if you want Scryer's post-processing scripts to run Python, or anything
in the container to shell out to ffmpeg.

## Image

```
ghcr.io/dougimus/scryer:24-latest
```

Built for `linux/amd64` and `linux/arm64`, matching upstream.

Use it anywhere the upstream image is used, e.g. in Compose:

```yaml
services:
  scryer:
    image: ghcr.io/dougimus/scryer:24-latest
    container_name: scryer
    restart: unless-stopped
    ports:
      - "8080:8080"
    volumes:
      - scryer-config:/config
      - /path/to/media:/data

volumes:
  scryer-config:
```

## Builds

GitHub Actions rebuilds and republishes the image:

- on pushes to `main` that touch the `Dockerfile` or the workflow,
- on manual dispatch, and
- weekly (Mondays 06:17 UTC), so new upstream 0.24.x releases and
  Alpine package updates are picked up without a commit here.

Not affiliated with the Scryer project. Scryer itself is GPL-3.0; see
the [upstream repository](https://github.com/scryer-media/scryer) for
source.
