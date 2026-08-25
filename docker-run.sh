#!/usr/bin/env bash
set -euo pipefail

currDir=$(pwd)

# What runs inside the container when no arguments are given.
default_cmd='bundle install && bundle exec jekyll serve --host 0.0.0.0'

# Pass arguments to run something else instead:
#   ./docker-run.sh bash
#   ./docker-run.sh bundle exec jekyll build
if [ "$#" -gt 0 ]; then
  cmd="$*"
else
  cmd="$default_cmd"
fi

# --host 0.0.0.0 is required: Jekyll's default 127.0.0.1 bind is only reachable
# from inside the container, so the published port would refuse connections.
docker run --rm \
  -v "$currDir":/srv/jekyll \
  -p 4000:4000 \
  -it docker.io/jekyll/builder:4 \
  bash -c "$cmd"

# more commands at: https://github.com/MilanAryal/CLI-Cheat-Sheet/blob/master/jekyll-commands.md
