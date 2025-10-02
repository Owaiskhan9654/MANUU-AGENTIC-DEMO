#!/bin/bash

# Load variables from .env
source venv/bin/activate

set -o allexport
source .env
set +o allexport

orchestrate env activate Ash-test --apikey="$KILLER_API"
# Use the environment variables in a command
orchestrate connections add --app-id github_connection
orchestrate connections add --app-id email_connection

orchestrate connections set-credentials -a email_connection --env live -e "email_token=${EMAIL_TOKEN}"
orchestrate connections set-credentials -a github_connection --env live -e "github_token=${GITHUB_TOKEN}"
# orchestrate connections set-credentials -a watsonxai --env draft -e "modelid=${MODEL_ID}" -e "projectid=${PROJECT_ID}" -e "apikey=${WATSONX_API_KEY}"
