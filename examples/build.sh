#!/bin/bash

# Set script to exit immediately on error
set -e

# Define directories
BAL_EXAMPLES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BAL_CENTRAL_DIR="$HOME/.ballerina/repositories/central.ballerina.io"
BAL_HOME_DIR="$BAL_EXAMPLES_DIR/../ballerina"

# Validate input command
if [[ $# -lt 1 || $# -gt 2 ]]; then
  echo "Usage: $0 <build|run> [--graalvm]"
  exit 1
fi

case "$1" in
  build)
    BAL_CMD="build"
    ;;
  run)
    BAL_CMD="run"
    ;;
  *)
    echo "Invalid command provided: '$1'. Please provide 'build' or 'run' as the command."
    exit 1
    ;;
esac

# Optional GraalVM flag, forwarded from the Gradle build
GRAALVM_FLAG="${2:-}"

# Remove cache directories in the central repository
echo "Cleaning cache directories in the central repository..."
while IFS= read -r -d '' dir; do
  rm -r "$dir"
done < <(find "$BAL_CENTRAL_DIR" -maxdepth 1 -type d -name "cache-*" -print0 2>/dev/null)

# Pack every package of the repository and make it resolvable from the local and central repositories
# The netsuite package comes first, because the other packages depend on it
PACKAGE_DIRS=("$BAL_HOME_DIR/netsuite")
for dir in "$BAL_HOME_DIR"/*/; do
  dir="${dir%/}"
  if [[ -f "$dir/Ballerina.toml" && "$(basename "$dir")" != "netsuite" ]]; then
    PACKAGE_DIRS+=("$dir")
  fi
done
for dir in "${PACKAGE_DIRS[@]}"; do
  # Only the first `name` line is the package name
  BAL_PACKAGE_NAME=$(awk -F'"' '/^name/ {print $2; exit}' "$dir/Ballerina.toml")
  echo "Packing and pushing $BAL_PACKAGE_NAME..."
  (cd "$dir" && bal pack && bal push --repository=local)

  BAL_DESTINATION_DIR="$BAL_CENTRAL_DIR/bala/ballerinax/$BAL_PACKAGE_NAME"
  BAL_SOURCE_DIR="$HOME/.ballerina/repositories/local/bala/ballerinax/$BAL_PACKAGE_NAME"
  mkdir -p "$BAL_CENTRAL_DIR/bala/ballerinax"
  if [[ -d "$BAL_DESTINATION_DIR" ]]; then
    rm -r "$BAL_DESTINATION_DIR"
  fi
  cp -r "$BAL_SOURCE_DIR" "$BAL_DESTINATION_DIR"
done

# Loop through examples in the examples directory and execute the command
echo "Processing examples in the examples directory..."
FAILED_EXAMPLES=()
cd "$BAL_EXAMPLES_DIR"
for dir in "$BAL_EXAMPLES_DIR"/*/; do
  dir="${dir%/}" # Remove trailing slash
  # Skip the build directory
  if [[ "$(basename "$dir")" == "build" ]]; then
    continue
  fi
  echo "Processing example: $dir"
  # Go on with the other examples when one fails, and report the failure at the end
  if ! (cd "$dir" && bal "$BAL_CMD" $GRAALVM_FLAG); then
    FAILED_EXAMPLES+=("$(basename "$dir")")
  fi
done

if [[ ${#FAILED_EXAMPLES[@]} -gt 0 ]]; then
  echo "Failed examples: ${FAILED_EXAMPLES[*]}"
  exit 1
fi

echo "Script execution completed successfully."
