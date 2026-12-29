# Derived from the upstream Scryer image, tracking the 0.24.x release line.
# Upstream publishes <minor>-latest tags for this purpose; 24-latest follows
# 0.24.x patch releases without moving to the next minor line.
FROM ghcr.io/scryer-media/scryer:24-latest

# The upstream image is Alpine with only ca-certificates and tzdata added,
# so it ships neither python3 nor ffmpeg. Install whichever is missing;
# the command -v checks keep this working if upstream ever adds either.
RUN set -eu; \
    pkgs=""; \
    command -v python3 >/dev/null 2>&1 || pkgs="$pkgs python3"; \
    command -v ffmpeg >/dev/null 2>&1 || pkgs="$pkgs ffmpeg"; \
    if [ -n "$pkgs" ]; then \
        apk add --no-cache $pkgs; \
    fi; \
    python3 --version; \
    ffmpeg -version | head -n 1
