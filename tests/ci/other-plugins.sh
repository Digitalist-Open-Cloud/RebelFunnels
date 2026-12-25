#!/bin/bash
# Fetches the plugin that some tests of this plugin need, into the Matomo the tests run in.
# Runs in the Matomo directory. If it cannot be fetched, its tests skip.
set -u

rm -rf plugins/RebelMyForms
git clone --quiet --depth=1 --branch 6.x-dev https://github.com/Digitalist-Open-Cloud/RebelMyForms plugins/RebelMyForms \
  && echo "Fetched RebelMyForms." || echo "Could not fetch RebelMyForms, its tests will be skipped."
