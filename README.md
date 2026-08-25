# Jalpc

This is the source to my static site at https://sebagomez.github.io

## How it works

Make your career changes or customizations in the files under the [_data/index](_data/index) directory.  
Make sure you test it locally by running the [docker-run](./docker-run.sh) script, then open http://localhost:4000.  
Once you're happy with it, run [deploy](./deploy.sh) to copy the built site into the `sebagomez.github.io` repo, then commit and push from there... this is just the builder.

Heads up: changes to `_config.yml` are not picked up while the server is running, so stop it and launch it again after editing that file.
