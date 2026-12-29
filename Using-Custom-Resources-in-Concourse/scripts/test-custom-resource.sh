#!/bin/bash
set -e

IMAGE=$1
OPERATION=$2

if [ -z "$IMAGE" ] || [ -z "$OPERATION" ]; then
  echo "Usage: $0 <image-name> <check|in|out>"
  exit 1
fi

case "$OPERATION" in
  check)
    echo "--- Testing check ---"
    echo '{"source":{"pattern":"*.txt"},"version":null}' | \
      docker run -i --rm "$IMAGE" /opt/resource/check
    ;;
  in)
    echo "--- Testing in ---"
    tmp_dir=$(mktemp -d)
    echo '{"source":{"pattern":"*.txt"},"version":{"timestamp":"'"$(date +%s)"'"}}' | \
      docker run -i --rm -v "$tmp_dir:/tmp/destination" "$IMAGE" /opt/resource/in /tmp/destination
    echo "Contents of $tmp_dir:"
    ls -la "$tmp_dir"
    cat "$tmp_dir/monitored_file.txt" 2>/dev/null || true
    rm -rf "$tmp_dir"
    ;;
  out)
    echo "--- Testing out ---"
    tmp_dir=$(mktemp -d)
    echo "sample published content" > "$tmp_dir/test.txt"
    echo '{"source":{},"params":{"file":"test.txt"}}' | \
      docker run -i --rm -v "$tmp_dir:/tmp/source" "$IMAGE" /opt/resource/out /tmp/source
    rm -rf "$tmp_dir"
    ;;
  *)
    echo "Unknown operation: $OPERATION (use check, in, or out)"
    exit 1
    ;;
esac
