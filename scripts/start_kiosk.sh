#!/bin/bash
# Clear Chromium's "restore pages?" crash bubble left over from a hard power-off
sed -i 's/"exit_type":"Crashed"/"exit_type":"Normal"/; s/"exited_cleanly":false/"exited_cleanly":true/' \
  "$HOME/.config/chromium/Default/Preferences" 2>/dev/null

# Wait (up to 60s) for the MagicMirror server to come up before opening the browser
for i in $(seq 1 60); do
  curl -s -o /dev/null http://localhost:8080 && break
  sleep 1
done

exec chromium-browser \
  --kiosk \
  --noerrdialogs \
  --disable-infobars \
  --disable-session-crashed-bubble \
  --disable-pinch \
  --overscroll-history-navigation=0 \
  --check-for-update-interval=31536000 \
  --autoplay-policy=no-user-gesture-required \
  http://localhost:8080
