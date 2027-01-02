#!/bin/sh
#
# The website of AppleCat, an accessible IRC client
# Copyright (C) 2026 Jeremiah Ticket
#
# This program is free software: you can redistribute it and/or modify it under
# the terms of the GNU General Public License as published by the Free Software
# Foundation, either version 3 of the License, or (at your option) any later
# version.
#
# This program is distributed in the hope that it will be useful, but WITHOUT ANY
# WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A
# PARTICULAR PURPOSE. See the GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License along with
# this program. If not, see <https://www.gnu.org/licenses/>.
#
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Builds dev.terrible.fail/applecat from checkouts that are beside each other:
#
#   ./build.sh CHECKOUTS OUTPUT
#
# CHECKOUTS has core at dev, windows, mac and linux at main, and windows-dev, mac-dev and linux-dev
# at dev, besides plugins and scripts. core, plugins and scripts need their submodules. OUTPUT is
# made anew.
set -eu
[ $# -eq 2 ] || { sed -n '20,26p' "$0" >&2; exit 2; }
here=$(cd "$(dirname "$0")" && pwd)
from=$1 output=$2
core=$from/core plugins=$from/plugins scripts=$from/scripts
export MSBUILDDISABLENODEREUSE=1

# These hold for all that is built here, the plugins and libraries too: only the packages that the
# lock files name, and only from nuget.org, whatever the computer has set up.
export RestoreLockedMode=true RestoreConfigFile="$here/nuget.config"

tool=$core/tools/AppleCat.Site
dotnet build "$tool" --configuration Release -p:UseSharedCompilation=false -verbosity:quiet -nologo
site() { dotnet run --project "$tool" --configuration Release --no-build -- "$@"; }

rm -rf "$output"
# Until the first release of a version, main has no guides for it, and those for dev are the only
# ones. One that has none at all gets a page without them.
set --
for version in windows mac linux terminal mac-terminal; do
    folder=$version/docs/guide next=$version-dev/docs/guide
    case $version in
        terminal | mac-terminal) folder=linux/docs/terminal next=linux-dev/docs/terminal ;;
    esac
    # One guide is for the terminal of Linux and of the Mac. From before it had the Mac in it, there is no list of settings for that.
    if [ "$version" = mac-terminal ]; then
        [ -f "$from/$folder/settings-mac.tsv" ] || folder=none
        [ -f "$from/$next/settings-mac.tsv" ] || next=none
    fi
    [ ! -d "$from/$folder" ] || set -- "$@" "$version=$from/$folder"
    [ "$next" = none ] || set -- "$@" "$version-dev=$from/$next"
done
site docs "$core/docs/scripting.md" "$here/differences.md" "$output" "$@"

"$plugins/scripts/pack.sh"
site catalog plugins "$plugins/artifacts/packages" "$output/plugins"
"$scripts/tools/pack.sh"
site catalog scripts "$scripts/artifacts/packages" "$output/scripts"

site contents "$output"
for page in index.html 404.html contents/index.html docs/index.html windows/index.html mac/index.html linux/index.html terminal/index.html mac-terminal/index.html plugins/index.json scripts/index.json; do
    [ -s "$output/$page" ] || { echo "The site has no $page." >&2; exit 1; }
done
site check "$output"
