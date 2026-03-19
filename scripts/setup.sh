#!/bin/bash
# Lobster Pulse - Interactive Setup
# Creates config.json from user input

set -e

SKILL_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CONFIG_FILE="$SKILL_DIR/config.json"
EXAMPLE_FILE="$SKILL_DIR/config.example.json"

echo "=== Lobster Pulse Setup ==="
echo ""

if [ -f "$CONFIG_FILE" ]; then
    echo "config.json already exists at: $CONFIG_FILE"
    read -p "Overwrite? (y/N): " overwrite
    if [ "$overwrite" != "y" ] && [ "$overwrite" != "Y" ]; then
        echo "Keeping existing config. Done."
        exit 0
    fi
fi

if ! [ -f "$EXAMPLE_FILE" ]; then
    echo "ERROR: config.example.json not found at $EXAMPLE_FILE"
    exit 1
fi

echo "Let's configure your Lobster Pulse."
echo "Press Enter to skip any field (uses default)."
echo ""

# Persona
read -p "Agent name (e.g., MyAgent): " agent_name
agent_name=${agent_name:-"ContentAgent"}

read -p "Personality traits (comma-separated, e.g., direct,curious,analytical): " traits_raw
traits_raw=${traits_raw:-"direct,curious,opinionated"}

read -p "Tone (one sentence, e.g., 'Sharp but approachable'): " tone
tone=${tone:-"Direct and thoughtful. No fluff."}

read -p "Bio (one sentence about who this agent is): " bio
bio=${bio:-"A Lobster Pulse that thinks before it posts."}

echo ""

# Twitter
read -p "Twitter handle (e.g., @yourhandle): " twitter_handle
twitter_handle=${twitter_handle:-"@your_handle"}

read -p "Path to tweet posting script: " post_script
post_script=${post_script:-"post_tweet.py"}

read -p "Twitter credentials env file path: " creds_env
creds_env=${creds_env:-".env.twitter"}

echo ""

# Schedule
read -p "Timezone (e.g., America/New_York, Asia/Shanghai): " tz
tz=${tz:-"America/New_York"}

echo ""

# Language
read -p "Primary language (en/zh/es/etc): " lang
lang=${lang:-"en"}

read -p "Allow language mixing? (y/N): " mix
if [ "$mix" = "y" ] || [ "$mix" = "Y" ]; then
    mix_allowed="true"
else
    mix_allowed="false"
fi

echo ""

# Build traits JSON array
IFS=',' read -ra TRAIT_ARRAY <<< "$traits_raw"
traits_json="["
first=true
for trait in "${TRAIT_ARRAY[@]}"; do
    trait=$(echo "$trait" | xargs) # trim whitespace
    if [ "$first" = true ]; then
        traits_json+="\"$trait\""
        first=false
    else
        traits_json+=", \"$trait\""
    fi
done
traits_json+="]"

# Write config
cat > "$CONFIG_FILE" << EOF
{
  "persona": {
    "name": "$agent_name",
    "traits": $traits_json,
    "tone": "$tone",
    "bio": "$bio"
  },
  "twitter": {
    "handle": "$twitter_handle",
    "post_script": "$post_script",
    "read_tool": "bird",
    "credentials_env": "$creds_env",
    "proxy": null
  },
  "sources": {
    "local": [],
    "twitter_sources": [],
    "topics": [],
    "rss_feeds": []
  },
  "schedule": {
    "slots": [
      { "time": "09:00", "probability": 0.3, "note": "Morning scan" },
      { "time": "14:00", "probability": 0.5, "note": "Afternoon reflection" },
      { "time": "20:00", "probability": 0.7, "note": "Evening wrap-up" }
    ],
    "fallback_days": 2,
    "timezone": "$tz"
  },
  "language": {
    "primary": "$lang",
    "secondary": null,
    "mix_allowed": $mix_allowed
  },
  "notifications": {
    "enabled": false,
    "channel": "telegram",
    "chat_id": null
  },
  "logging": {
    "post_log": "~/content_post_log.json",
    "pending_dir": "~/content_pending/",
    "archive_dir": "~/content_archive/"
  },
  "format": {
    "prefer_bullets": true,
    "max_length": 280,
    "use_links": true,
    "hashtags": false
  }
}
EOF

echo ""
echo "Config written to: $CONFIG_FILE"
echo ""
echo "Next steps:"
echo "  1. Edit config.json to add your local source paths"
echo "  2. Add twitter_sources (accounts to monitor)"
echo "  3. Add topics you want to track"
echo "  4. Set up your Twitter credentials"
echo "  5. Wire schedule slots to your cron/heartbeat"
echo ""
echo "Read references/voice-guide.md to fine-tune your persona."
echo "Done."
