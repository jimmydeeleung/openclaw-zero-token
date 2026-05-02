#!/usr/bin/env bash
set -euo pipefail
NODE_BIN="$(command -v node || echo /usr/local/bin/node)"
PLIST="$HOME/Library/LaunchAgents/ai.openclaw.gateway.plist"
cat > "$PLIST" <<"PL" 
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
  <dict>
    <key>Label</key>
    <string>ai.openclaw.gateway</string>
    <key>ProgramArguments</key>
    <array>
      <string>${NODE_BIN}</string>
      <string>/Users/jimmylang/Documents/openclaw-zero-token/dist/index.js</string>
      <string>gateway</string>
      <string>--port</string>
      <string>18789</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>WorkingDirectory</key>
    <string>/Users/jimmylang/Documents/openclaw-zero-token</string>
    <key>StandardOutPath</key>
    <string>/Users/jimmylang/.openclaw/logs/gateway.log</string>
    <key>StandardErrorPath</key>
    <string>/Users/jimmylang/.openclaw/logs/gateway.err.log</string>
  </dict>
</plist>
PL

echo "Configured plist at $PLIST" 
launchctl unload -w "$PLIST" 2>/dev/null || true
launchctl load -w "$PLIST" 2>/dev/null || true

echo "Autostart configured on port 18789" 
