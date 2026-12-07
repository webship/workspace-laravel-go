#!/usr/bin/env bash

# workspace-name: Laravel Go (beta)

# Installed by the laravel-go plugin (plugins.sh --install laravel-go); __WORKSPACE__ is the workspace it was installed into.
#
# Build an app of Laravel's Go edition in containers (DDEV by default) at https://<name>.ddev.site:
# the app the official installer makes (`laravel new --go`), with the step pack's test app on it
# (the accounts pages the beta does not ship yet; --no-test-app leaves it out). With --install the
# workspace account is its first account; with --add-users it also gets the default accounts.

# Bootstrap.
# Find the workspace tooling from this script, so a fresh clone needs no setup.
WORKSPACE_SCRIPTS="${WORKSPACE_SCRIPTS:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../core/scripts" && pwd)}";
source ${WORKSPACE_SCRIPTS}/bootstrap.sh || exit 1 ;

# Load workspace settings.
eval $(parse_yaml ${WORKSPACE_CONFIG}/workspace.__WORKSPACE__.settings.yml);

# Distribution.
distribution_name="laravel-go";
distribution_title="Laravel Go";

ARGPARSE_DESCRIPTION="Build an app of ${distribution_title} (beta) in __WORKSPACE__"
# The args file comes with the plugin: core/scripts/plugins/laravel-go/ is where plugins.sh --install puts it.
source ${WORKSPACE_SCRIPTS}/plugins/laravel-go/args/arg-laravel-go.sh || exit 1 ;

shift $#;

laravel_go_build ;
