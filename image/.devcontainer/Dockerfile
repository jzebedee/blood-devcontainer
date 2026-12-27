FROM mcr.microsoft.com/devcontainers/base:3-noble

LABEL org.opencontainers.image.source=https://github.com/jzebedee/blood-devcontainer

# libclang-rt-dev provides the sanitizer and PGO runtimes; lld provides wasm-ld.
RUN apt-get update \
    && apt-get install -y --no-install-recommends clang libclang-rt-dev lld \
    && rm -rf /var/lib/apt/lists/*

# Blood looks for toolchains in ~/.blood, so install as the development user.
USER vscode
ARG BLOOD_VERSION
RUN curl -fsSL "https://raw.githubusercontent.com/anomalyco/blood/v${BLOOD_VERSION}/tools/install/install.sh" -o /tmp/install.sh \
    && sh /tmp/install.sh --version "${BLOOD_VERSION}" \
    && rm /tmp/install.sh

USER root
ENV PATH="/home/vscode/.blood/bin:${PATH}"
