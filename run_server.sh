#!/bin/sh
# Local preview at http://127.0.0.1:4000, rebuilt and reloaded when a file changes.
# The gems live in ~/.gem/personal_web, outside the repository. First-time setup:
#   GEM_HOME=~/.gem/personal_web gem install bundler:2.2.19
#   GEM_HOME=~/.gem/personal_web BUNDLE_PATH=~/.gem/personal_web ~/.gem/personal_web/bin/bundle _2.2.19_ install
cd "$(dirname "$0")"
export GEM_HOME="$HOME/.gem/personal_web" BUNDLE_PATH="$HOME/.gem/personal_web" PATH="$HOME/.gem/personal_web/bin:$PATH"
exec bundle _2.2.19_ exec jekyll liveserve "$@"
