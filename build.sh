#!/bin/bash
set -e
cd "$(dirname "$0")"
export PATH="$(brew --prefix)/opt/ruby/bin:$PATH"
# Sass reads the stylesheets with the locale's encoding.
export LANG="${LANG:-en_US.UTF-8}"

bundle check || bundle install
bundle exec jekyll build
bundle exec jekyll serve --incremental --future --unpublished
