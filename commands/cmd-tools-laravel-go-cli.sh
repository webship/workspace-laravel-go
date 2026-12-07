#!/usr/bin/env bash

# Installed by the laravel-go plugin (plugins.sh --install laravel-go); __WORKSPACE__ is the workspace it was installed into.
#
# The commands of one app of Laravel's Go edition in this workspace, in its container: say what the
# app is, run one of its commands, compile it again, switch between production and debug mode, put
# it down for maintenance and up again, add or remove the default accounts. Nothing here runs on
# the host.

# Bootstrap.
# Find the workspace tooling from this script, so a fresh clone needs no setup.
WORKSPACE_SCRIPTS="${WORKSPACE_SCRIPTS:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../core/scripts" && pwd)}";
source ${WORKSPACE_SCRIPTS}/bootstrap.sh || exit 1 ;

# Load workspace settings.
eval $(parse_yaml ${WORKSPACE_CONFIG}/workspace.__WORKSPACE__.settings.yml);

# Distribution.
distribution_name="laravel-go";

ARGPARSE_DESCRIPTION="Run the commands of a Laravel Go app of __WORKSPACE__: status, a command, a rebuild, production or debug mode, maintenance mode, the default accounts"
# The args file comes with the plugin: core/scripts/plugins/laravel-go/ is where plugins.sh --install puts it.
source ${WORKSPACE_SCRIPTS}/plugins/laravel-go/args/arg-laravel-go-cli.sh || exit 1 ;

shift $#;

laravel_go_cli_tool ;
