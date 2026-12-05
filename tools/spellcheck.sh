#!/bin/bash

# Spellcheck script for BuildingComputerSecurity
# This script uses Vale to perform spellchecking and style linting
# based on the project's vale_styles configuration.

# Ensure we are in the project root
PROJECT_ROOT="$(pwd)"
MANUSCRIPT_DIR="$PROJECT_ROOT/manuscript"

if [ ! -d "$MANUSCRIPT_DIR" ]; then
    echo "Error: Manuscript directory not found at $MANUSCRIPT_DIR"
    exit 1
fi

# Check if vale is installed
if ! command -v vale &> /dev/null; then
    echo "Error: 'vale' is not installed."
    echo "Please install Vale: https://vale.sh/docs/installation/"
    exit 1
fi

echo "Running spellcheck and style linting on manuscript files..."
echo "----------------------------------------------------------"

# Run vale on all .txt files in the manuscript directory
# We include .wip files as well since they are part of the draft
vale "$MANUSCRIPT_DIR"/**/*.txt "$MANUSCRIPT_DIR"/**/*.wip

RESULT=$?

if [ $RESULT -eq 0 ]; then
    echo "----------------------------------------------------------"
    echo "✅ No spelling or style issues found!"
else
    echo "----------------------------------------------------------"
    echo "❌ Issues found. Please review the output above."
fi

exit $RESULT
