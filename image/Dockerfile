FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04@sha256:d94c97dd9cacf183d0a6fd12a8e87b526e9e928307674ae9c94139139c0c6eae

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates clang curl libc6-dev lld \
    && rm -rf /var/lib/apt/lists/*

ARG TARGETARCH

USER vscode
ENV PATH="/home/vscode/.blood/bin:${PATH}"

# Use Blood's standard toolchain layout so project-pinned versions can coexist.
RUN set -eu; \
    version=0.0.23; \
    repo=anomalyco/blood; \
    case "$TARGETARCH" in \
        amd64) arch=x86_64; sha256=22bc7b4896607dfc0d69dab91db54416b94367b81646e77d12054f682866ec9a ;; \
        arm64) arch=arm64; sha256=d91624e00ac7560d213b17b6e0e44bd147710971a15a4fbd6985bf6efb506d7e ;; \
        *) echo "Unsupported Blood architecture: $TARGETARCH" >&2; exit 1 ;; \
    esac; \
    root="$HOME/.blood"; \
    toolchain="$root/toolchains/v$version"; \
    archive=$(mktemp); \
    curl -fsSL "https://github.com/$repo/releases/download/v$version/blood-$version-linux-$arch.tar.gz" -o "$archive"; \
    printf '%s  %s\n' "$sha256" "$archive" | sha256sum -c -; \
    mkdir -p "$toolchain" "$root/bin"; \
    tar -xzf "$archive" -C "$toolchain"; \
    rm "$archive"; \
    test -x "$toolchain/blood"; \
    test -r "$toolchain/std-store/sysroot.k2"; \
    printf '%s\n' "$repo" > "$toolchain/.source-repo"; \
    printf '%s\n' "$sha256" > "$toolchain/.archive-sha256"; \
    ln -s "toolchains/v$version" "$root/default"; \
    ln -s ../default/blood "$root/bin/blood"
