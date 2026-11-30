
#!/bin/bash

set -e

cd /home/runner/actions-runner

# Register runner if it has not been configured
if [ ! -f .runner ]; then

    echo "Registering GitHub Actions Runner..."

    ./config.sh \
        --url "$GITHUB_URL" \
        --token "$RUNNER_TOKEN" \
        --name "$RUNNER_NAME" \
        --unattended \
        --replace \
        --work "_work"

else

    echo "Runner already configured."

fi

# Start the GitHub Actions Runner
echo "Starting GitHub Actions Runner..."

exec ./run.sh
