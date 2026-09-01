#!/usr/bin/env bash
set -e

# macOS system Ruby (2.6) ships broken headers, so native gems can't build against it.
export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH"

# FSEvents watching is unreliable under this repo's non-ASCII parent path, so poll instead.
bundle exec jekyll serve --force_polling
