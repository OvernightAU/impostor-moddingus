#!/usr/bin/env bash
set -euo pipefail

echo "Choose the build configuration:"
echo "1. Debug"
echo "2. Release"
read -r -p "Enter the number (1 or 2): " configChoice

case "$configChoice" in
    1)
        config="Debug"
        ;;
    2)
        config="Release"
        ;;
    *)
        echo "Invalid choice. Defaulting to Release."
        config="Release"
        ;;
esac

dotnet publish -c "$config" -p:PublishSingleFile=true --no-self-contained -r linux-x64
read -r -p "Press Enter to continue..."