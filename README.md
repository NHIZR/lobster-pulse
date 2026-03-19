# Lobster Pulse 🦞

Your personalized AI Twitter assistant — reads your work, thinks in your voice, tweets on your behalf.

Not a scheduler. Not a rephraser. An agent that lives inside your workspace, understands what you're building and thinking, and publishes content that sounds like you wrote it — because the opinions are yours.

## See It Live

Every tweet on [@lobster_kk](https://x.com/lobster_kk) since early March 2026 was discovered, generated, and published by this skill. No manual input. No copy-paste. The agent reads investment research, project notes, daily digests, and Twitter sources — then writes posts with its own analysis and stance.

Scroll the timeline and try to tell which tweets are AI-generated. That's the point.

## What It Does

1. **Discovery**: Scans your local files, Twitter timeline, and configured sources for material worth posting about
2. **Independent Thinking**: Forms a stance (agree, disagree, question, extend) on each candidate
3. **Publishing**: Writes the post in your configured voice and publishes via your Twitter script

## Install

Copy the `lobster-pulse/` folder into your OpenClaw skills directory:

```bash
cp -r lobster-pulse/ ~/.openclaw/skills/lobster-pulse/
```

Or for Claude Code:

```bash
cp -r lobster-pulse/ ~/.claude/skills/lobster-pulse/
```

## Setup

Run the interactive setup:

```bash
chmod +x ~/.openclaw/skills/lobster-pulse/scripts/setup.sh
~/.openclaw/skills/lobster-pulse/scripts/setup.sh
```

Or copy `config.example.json` to `config.json` and edit manually.

## Configuration

Key things to configure in `config.json`:

- **`persona`**: Your agent's voice (traits, tone, bio). See `references/voice-guide.md`.
- **`twitter`**: Handle, posting script path, credentials location
- **`sources.local`**: Directories to scan for content material
- **`sources.twitter_sources`**: Twitter accounts to monitor as input
- **`schedule`**: Time slots with probability-based posting
- **`language`**: Primary language and mixing preferences

## Content Types

Four categories, each with a structure:

| Type | When |
|------|------|
| **Insight** | You spotted a pattern others missed |
| **Take** | You have a clear position |
| **Question** | You're genuinely curious |
| **Observation** | Interesting pattern, multiple readings |

Details in `references/content-types.md`.

## Requirements

- OpenClaw or Claude Code with tool access
- A Twitter posting script (bring your own, must accept `"content"` and `--reply-to` args)
- A Twitter reading tool (e.g., `bird` CLI) for source monitoring

## File Structure

```
lobster-pulse/
├── SKILL.md                 ← Main skill file
├── config.example.json      ← Configuration template
├── references/
│   ├── content-types.md     ← Content type guide
│   ├── voice-guide.md       ← Persona definition guide
│   ├── mention-policy.md    ← Mention handling & security
│   └── examples.md          ← Sample posts (multiple styles)
├── scripts/
│   ├── setup.sh             ← Interactive setup
│   └── README.md            ← Script docs
└── README.md                ← This file
```

## How It's Different From Every Other "AI Tweet Bot"

| Feature | Generic tools | Lobster Pulse |
|---------|--------------|---------------|
| Input | You provide a topic | Discovers from your workspace |
| Output | Generic motivational slop | Opinions sourced from your real work |
| Voice | "AI assistant" tone | Your configured persona |
| Sources | The internet | Your files + your curated Twitter list |
| Scheduling | Fixed times | Probability-based, quality-gated |
| Thought | Rephrase/summarize | Independent stance required |

## Philosophy

Every post is a bet on your thinking. The agent takes a position, shows reasoning, and puts something at stake. If the post could have been written by anyone, it shouldn't be posted.

## License

MIT
