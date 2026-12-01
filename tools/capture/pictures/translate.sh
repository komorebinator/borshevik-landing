#!/usr/bin/env bash
# makes: translate
# A paragraph of a PDF in the other language selected and translated with Super+T.
. "$(dirname "$0")/../lib.sh"
pdfs
fresh
# Papers maximized and fitting the page's width, as the scenes' places are of the document at
# that size: Papers opens as it was last closed, which bwm-tiles leaves tiled on the left half,
# and there the selection ran past the window's edge and scrolled the page (2026-12-01). The
# zoom it keeps for each document, in its own gvfs metadata, would win over sizing-mode
c session "flatpak run --command=gsettings org.gnome.Papers set org.gnome.Papers.Default window-maximized true
    flatpak run --command=gsettings org.gnome.Papers set org.gnome.Papers.Default sizing-mode fit-width
    rm -rf ~/.var/app/org.gnome.Papers/data/gvfs-metadata"
if [[ $lang == ru ]]; then papers Cloudberry.pdf; else papers Морошка.pdf; fi
sleep 7
c click 700 750
film "translate-$lang" translate 0.1 9.6
c key esc
