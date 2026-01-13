#!/bin/sh
set -e

# Read inputs from environment variables
# GitHub Actions passes inputs as INPUT_<NAME> in uppercase
AZURE_REGION="${INPUT_AZURE_REGION}"
USER_NAME="${INPUT_USER_NAME}"

# Generate greeting
TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
GREETING="👋 Hello ${USER_NAME}! Welcome to Azure ${AZURE_REGION}"

# Print to console (visible in workflow logs)
echo "::notice::${GREETING}"
echo "Generated at: ${TIMESTAMP}"

# Set outputs for use in subsequent workflow steps
# Syntax: echo "::set-output name=<output-name>::<value>"
echo "::set-output name=greeting-message::${GREETING}"
echo "::set-output name=timestamp::${TIMESTAMP}"

# Exit with success
exit 0