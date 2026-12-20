#!/usr/bin/env bash
# Publish index.html at https://ianmiell.com/reading/. Run with sudo; rerun after editing the page.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
site=/etc/nginx/sites-available/ianmiell.com
snippet=/etc/nginx/snippets/reading.conf

install -d -m 755 /var/www/reading
install -m 644 "$here/../index.html" /var/www/reading/index.html
install -m 644 "$here/reading.conf" "$snippet"

if ! grep -qF 'include snippets/reading.conf;' "$site"; then
    # put it after the reading lists, before the WordPress catch-all
    anchor=
    for a in psychoanalysis joyce litcrit people-3d; do
        if grep -qF "include snippets/$a.conf;" "$site"; then anchor=$a; break; fi
    done
    [ -n "$anchor" ] || { echo "no include to anchor on in $site" >&2; exit 1; }
    cp -p "$site" "$site.bak-reading"
    sed -i "/include snippets\/$anchor.conf;/a\\
\\
    ## reading lists hub (~/git/ianmiell/reading-lists)\\
    include snippets/reading.conf;" "$site"
    grep -qF 'include snippets/reading.conf;' "$site" || { echo "failed to add the include to $site" >&2; exit 1; }
fi

if nginx -t; then
    systemctl reload nginx
    echo "Live at https://ianmiell.com/reading/"
else
    echo "nginx -t failed; restoring $site" >&2
    [ -f "$site.bak-reading" ] && cp -p "$site.bak-reading" "$site"
    exit 1
fi
