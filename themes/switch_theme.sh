#!/bin/bash

CUR_DIR=`pwd`
SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

apply_theme() {
  for app in */; do
    if [[ "$app" == *"ignore"* ]]; then
      continue
    fi
    echo $app
    if [ -x "${app}/install" ]; then
      cd $app
      ./install $1
      cd ..
    else
      echo "    > no install script found; skipping"
    fi
  done
}

cd "$SCRIPT_DIR"
if [ $# -gt 0 ]; then
  apply_theme "$1"
else
  echo ">> Following apps will switch to the selected theme:"
  find . -type f -name 'install' -exec dirname -- {} + | sed 's|.*/||' | sort | uniq | sed 's/^/  /'
  echo ">> Following themes are available."
  mapfile -t  themes < <(find . -type f -name '*.theme' -exec basename -a -s .theme -- {} + | sort | uniq ) # | sed 's/^/  /')
  PS3=">> Select a theme by number (or Ctrl+C to quit): "
  select theme in "${themes[@]}"; do
    if [[ -n "$theme" ]]; then
        echo "You selected: $theme"
        apply_theme $theme
        break
    else
        echo "Invalid selection. Please enter a valid number."
    fi
done
fi
cd "$CUR_DIR"
