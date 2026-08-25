$ErrorActionPreference = 'Stop'

# Excludes match deploy.sh: build spillover that should not reach the published
# site. README.md in particular is the target repo's own file, not this one's.
Copy-Item -Path ./_site/* -Destination ../sebagomez.github.io -Recurse -Force `
  -Exclude *.ps1,*.sh,package*.*,README.md
