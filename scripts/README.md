# Scripts

## setup.sh

Interactive first-time configuration. Run it once to generate `config.json`.

```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

What it does:
- Asks for persona (name, traits, tone, bio)
- Asks for Twitter handle and credentials path
- Asks for timezone and language preferences
- Writes `config.json` to the skill folder

What it doesn't do:
- Set up Twitter API credentials (you need to bring your own OAuth tokens)
- Create cron jobs (wire the schedule yourself)
- Install dependencies

After setup, edit `config.json` directly to add source paths, twitter_sources, and topics.

## Custom Scripts

The skill expects a tweet-posting script at the path configured in `twitter.post_script`. Your script should accept:

```bash
# Post a tweet
python3 your_script.py "Tweet content"

# Reply to a tweet
python3 your_script.py "Reply content" --reply-to TWEET_ID
```

Build your own or use any Twitter API wrapper that matches this interface.
