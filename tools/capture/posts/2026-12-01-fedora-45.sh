#!/usr/bin/env bash
# The picture of posts/2026-12-01-fedora-45, in the session's language (capture.sh prepare
# <en|ru> first for the other), taken once for the post on 2026-12-01 on the image that took
# Borshevik to Fedora 45 and GNOME 51.
#
# about.<lang>.webp: the whole screen, GNOME with Borshevik's wallpaper, and Settings' About page
# in a window in the middle of it, as it opens but for its height: 720 px, so the page ends with
# Software Information — the logo, the device name, GNOME's version, Borshevik as the system,
# the kernel — and Hardware Information below it is out of sight. In the test machine it names
# QEMU's virtual hardware, which says nothing about Borshevik.
. "$(dirname "$0")/../lib.sh"
post="$root/posts/2026-12-01-fedora-45"

fresh
c launch gnome-control-center system about; sleep 6
c place org.gnome.settings 230 106 980 720; sleep 2
keep about "$post/about.$lang.webp"
c key alt-f4
