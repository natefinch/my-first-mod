#!/bin/bash
# Helper script to run Gradle commands with the correct Java 21 for Minecraft modding.
# Usage: ./dev.sh <gradle-task> [args...]
# Examples:
#   ./dev.sh build
#   ./dev.sh runClient
#   ./dev.sh runServer
#   ./dev.sh genSources

export JAVA_HOME=/usr/local/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home

cd "$(dirname "$0")" || exit 1
./gradlew "$@"
