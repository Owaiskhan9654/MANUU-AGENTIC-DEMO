#!/usr/bin/env bash
set -x

source .venv/bin/activate
source .env
orchestrate env activate manuu-lab-env-1 --api-key="$manuu_lab_env_1"

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

for agent in web_search_agent python_agent github_agent financial_agent email_agent combined_global_agent; do
  orchestrate agents remove -n ${agent} -k native
done

for python_tool in  web_search_expert python_expert github_expert financial_expert email_expert ; do
  orchestrate tools remove -n ${python_tool}
done

for connection in email_connection github_connection; do
  orchestrate connections remove -a ${connection}
done