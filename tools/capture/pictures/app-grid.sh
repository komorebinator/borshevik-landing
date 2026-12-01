#!/usr/bin/env bash
# makes: app-grid
# The app grid, with the apps the App Manager installs by default.
. "$(dirname "$0")/../lib.sh"
fresh
c key meta_l-a; sleep 2
# the grid drops the Android folder a while after android's scene removed Android, and showed
# it until then, empty or with the launchers gone (2026-12-01): wait for it with the grid open
for _ in $(seq 30); do
    [[ "$(c eval "const f = a => (a.mapped && a.constructor?.name === 'FolderIcon' && a.name === 'Android') || a.get_children().some(f); f(global.stage)")" == false ]] && break
    sleep 1
done
keep app-grid
c key esc
