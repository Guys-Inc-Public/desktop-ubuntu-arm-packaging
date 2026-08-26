#!/bin/sh

# Fail the action as soon as any step fails. Without this every command runs
# regardless of the previous one's exit status and the job reports the status of
# the *last* command only, so a failing build or test suite is reported green.
set -e

git config --global --add safe.directory /github/workspace

yarn
yarn run postinstall
yarn build:prod
yarn run package
