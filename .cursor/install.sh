#!/usr/bin/env bash
#
# Idempotent install step for the Xamarin mobile-samples repository.
#
# This repository is a collection of ~2014 Xamarin samples. Most projects target
# Xamarin.iOS (macOS only), Xamarin.Android (Android SDK + legacy Xamarin), or
# Windows Phone / WinRT (Windows only) and cannot be built in a Linux container.
#
# The pure-C# / .NET Framework samples build and run on Linux via Mono. This
# script compiles those samples with xbuild so the environment is verified and
# the runnable artifacts are ready to use.
set -euo pipefail

cd "$(dirname "$0")/.."

echo "Mono version:"
mono --version | head -n 1

# Samples that build on Linux with Mono/xbuild (no mobile or Windows SDK needed).
projects=(
    "Phoneword/PhonewordCmd/PhonewordCmd.csproj"
    "TaskyPro/Tasky.Core/Tasky.Core.csproj"
)

for proj in "${projects[@]}"; do
    echo "==> Building ${proj}"
    xbuild /p:Configuration=Release "${proj}"
done

echo "Install complete: Linux-buildable samples compiled successfully."
