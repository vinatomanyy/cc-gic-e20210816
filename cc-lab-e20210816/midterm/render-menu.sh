#!/bin/bash
# Rebuilds /var/www/html/menu.html from the canteen database. Run as root.
set -euo pipefail

CNF=/etc/canteen/db.cnf
OUT=/var/www/html/menu.html
TMP=$(mktemp)

{
  echo "<!DOCTYPE html>"
  echo "<html><head><meta charset='utf-8'><title>ITC Canteen Menu</title></head><body>"
  echo "<h1>ITC Canteen Menu - MANY_Vinato (e20210816)</h1>"
  mysql --defaults-extra-file="$CNF" --html -D canteen \
        -e "SELECT id, item_name, price_usd, added_by FROM menu_items ORDER BY id"
  echo "<p>Database time: $(mysql --defaults-extra-file="$CNF" -N -B -e 'SELECT NOW()')</p>"
  echo "</body></html>"
} > "$TMP"

install -m 644 "$TMP" "$OUT"
rm -f "$TMP"
echo "menu.html rebuilt"
