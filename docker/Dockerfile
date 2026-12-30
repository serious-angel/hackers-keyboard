FROM eclipse-temurin:21-jdk-noble

ARG CMDLINE_TOOLS_VERSION=13114758
ARG CMDLINE_TOOLS_SHA256=7ec965280a073311c339e571cd5de778b9975026cfcbe79f2b1cdcb1e15317ee
ARG ANDROID_PLATFORM=android-37.0
ARG BUILD_TOOLS_VERSION=36.0.0
ARG NDK_VERSION=28.2.13676358
ARG CMAKE_VERSION=3.22.1

ENV ANDROID_HOME=/opt/android-sdk
ENV PATH="${PATH}:${ANDROID_HOME}/cmdline-tools/latest/bin"

SHELL ["/bin/bash", "-euxo", "pipefail", "-c"]

WORKDIR /tmp
RUN curl -fsSL -o cmdline-tools.zip \
        "https://dl.google.com/android/repository/commandlinetools-linux-${CMDLINE_TOOLS_VERSION}_latest.zip"; \
    echo "${CMDLINE_TOOLS_SHA256}  cmdline-tools.zip" | sha256sum -c -; \
    mkdir -p "${ANDROID_HOME}/cmdline-tools"; \
    jar xf cmdline-tools.zip; \
    chmod +x cmdline-tools/bin/*; \
    mv cmdline-tools "${ANDROID_HOME}/cmdline-tools/latest"; \
    rm cmdline-tools.zip; \
    sdkmanager --licenses < <(yes) > /dev/null; \
    sdkmanager --install \
        "platforms;${ANDROID_PLATFORM}" \
        "build-tools;${BUILD_TOOLS_VERSION}" \
        "ndk;${NDK_VERSION}" \
        "cmake;${CMAKE_VERSION}" > /dev/null

ENV HOME=/tmp \
    GRADLE_USER_HOME=/cache/gradle \
    ANDROID_USER_HOME=/cache/android

WORKDIR /src
CMD ["./gradlew", "--no-daemon", "assembleDebug"]
