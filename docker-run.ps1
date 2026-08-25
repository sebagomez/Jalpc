$ErrorActionPreference = 'Stop'

$currDir = (Get-Location).Path -replace '\\','/'

# What runs inside the container when no arguments are given.
$defaultCmd = 'bundle install && bundle exec jekyll serve --host 0.0.0.0'

# Pass arguments to run something else instead:
#   ./docker-run.ps1 bash
#   ./docker-run.ps1 bundle exec jekyll build
if ($args.Count -gt 0) {
    $cmd = $args -join ' '
} else {
    $cmd = $defaultCmd
}

# --host 0.0.0.0 is required: Jekyll's default 127.0.0.1 bind is only reachable
# from inside the container, so the published port would refuse connections.
docker run --rm `
  -v "${currDir}:/srv/jekyll" `
  -p 4000:4000 `
  -it docker.io/jekyll/builder:4 `
  bash -c $cmd

# more commands at: https://github.com/MilanAryal/CLI-Cheat-Sheet/blob/master/jekyll-commands.md
