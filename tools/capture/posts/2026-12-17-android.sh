#!/usr/bin/env bash
# The pictures of posts/2026-12-17-android, in the session's language (capture.sh prepare
# <en|ru> first for the other), taken once for the post on 2026-12-17 on the image that
# merged borshevik#112 and renamed the indicator's Show desktop, in the test machine with
# Android installed by it.
#
# android.<lang>.webp: Android's Settings in a window of its own, in the session's language,
# and the panel's Android indicator with its menu open: the post's news at a glance.
# folder.<lang>.webp: the app grid with the Android folder open, Android Settings and Apps
# and Permissions among its launchers, Android's apps named in the session's language.
. "$(dirname "$0")/../lib.sh"
post="$root/posts/2026-12-17-android"

# The middle of a mapped actor the JavaScript test picks, on the screen: "x y"
centre_of() { # test
    c eval "const f = a => a.get_children().flatMap(c => [c, ...f(c)]);
        const a = f(global.stage).find(a => a.mapped && ($1));
        a ? [a.get_transformed_position()[0] + a.width / 2, a.get_transformed_position()[1] + a.height / 2].map(Math.round).join(' ') : ''"
}

android() {
    gpu_shown
    android_installed
    c session "waydroid session stop >/dev/null 2>&1; true"; sleep 3

    # Android's Settings opened from its launcher, as anyone opens it: Android boots out of
    # sight, in software here, which takes a minute or two, and the window comes when it is up
    fresh
    c launch gtk-launch borshevik-android-settings
    for _ in $(seq 60); do
        c windows | grep -q '^waydroid.com.android.settings ' && break
        sleep 5
    done
    sleep 8
    c click $(centre_of "a.constructor?.name === 'AndroidIndicator'"); sleep 2
    keep android "$post/android.$lang.webp"
    c key esc; sleep 1
    c session "waydroid session stop >/dev/null 2>&1; true"; sleep 3

    # the folder after Android ran, and stopped, so no window of its own is on the desktop or
    # in the dock, and tester logged in again: Waydroid writes its apps' launchers as Android
    # boots, in Android's language, and the app grid keeps the names its icons had when the
    # session began, so the language's names show only from the next login
    c prepare "$lang"
    fresh
    c key meta_l-a; sleep 3
    c click $(centre_of "a.constructor?.name === 'FolderIcon' && a.name === 'Android'"); sleep 3
    keep folder "$post/folder.$lang.webp"
    # out of the folder, the grid and the overview, back to the empty desktop
    c key esc; sleep 1
    c eval "import('resource:///org/gnome/shell/ui/main.js').then(Main => Main.overview.hide()); true" >/dev/null
    sleep 2
}

case "${1:-}" in
    android) android ;;
    *) echo "usage: $0 android" >&2; exit 2 ;;
esac
