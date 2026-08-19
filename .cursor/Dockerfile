FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Mono provides the runtime (mono), the legacy build engine (xbuild) and the C#
# compiler (mcs) needed to build and run the cross-platform, pure-C# samples in
# this repository (e.g. the Phoneword console app and the Tasky.Core library).
# The Xamarin.iOS / Xamarin.Android / Windows samples require macOS, the Android
# SDK, or Windows respectively and cannot be built in a Linux container.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        mono-complete \
        ca-certificates \
        git \
        curl \
    && rm -rf /var/lib/apt/lists/*

USER ubuntu
