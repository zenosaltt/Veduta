#!/bin/bash
# LEARNER-OWNED
# Formats a Swift file after Claude edits it.
file=$(jq -r '.tool_input.file_path // empty')
case "$file" in
  *.swift) xcrun swift-format format --in-place "$file" ;;
esac
exit 0
