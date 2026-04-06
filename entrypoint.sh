#!/bin/bash
# Start virtual display for Patchright headed mode
Xvfb :99 -screen 0 1440x900x24 -nolisten tcp &
export DISPLAY=:99
sleep 1

cmd="$1"
case "$cmd" in
    script)
        # Run a mounted Python script: docker run -v ./my.py:/scripts/my.py patchright-docker script /scripts/my.py [args...]
        shift
        python3 "$@"
        ;;
    *)
        # Default: fetch mode. Pass URL and optional flags.
        python3 /app/fetch.py "$@"
        ;;
esac
