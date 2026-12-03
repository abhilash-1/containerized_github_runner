
#!/bin/bash

set -e

cd /home/runner/actions-runner

# Register runner if it has not been configured
# if [ ! -f .runner ]; then

#     echo "Registering GitHub Actions Runner..."

#     ./config.sh \
#         --url "$GITHUB_URL" \
#         --token "$RUNNER_TOKEN" \
#         --name "$RUNNER_NAME" \
#         --unattended \
#         --replace \
#         --work "_work"

# else

#     echo "Runner already configured."

# fi

# //Ephemeral runner configuration

EPHEMERAL_RUNNER=${EPHEMERAL_RUNNER:-false}

CONFIG_ARGS="
  --url $GITHUB_URL
  --token $RUNNER_TOKEN
  --name $RUNNER_NAME
  --unattended
  --replace
"

if [ -n "$RUNNER_LABELS" ]; then
    CONFIG_ARGS="$CONFIG_ARGS --labels $RUNNER_LABELS"
fi

if [ "$EPHEMERAL_RUNNER" = "true" ]; then
    CONFIG_ARGS="$CONFIG_ARGS --ephemeral"
fi

./config.sh $CONFIG_ARGS

# Start the GitHub Actions Runner
echo "Starting GitHub Actions Runner..."

exec ./run.sh
