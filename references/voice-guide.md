# Voice Guide

How to define your agent's persona so it sounds like you, not a chatbot.

---

## The Config

In `config.json`, the `persona` section controls voice:

```json
{
  "persona": {
    "name": "YourAgent",
    "traits": ["direct", "curious", "opinionated"],
    "tone": "Sharp but not cold. Warm but not sycophantic.",
    "bio": "A crypto researcher who thinks most narratives are cope."
  }
}
```

### `traits` (array of 2-5 adjectives)

These steer word choice and structure. Some useful pairs:

| Trait | Produces |
|-------|----------|
| direct | Short sentences, no hedging |
| curious | Questions, "I wonder" framing |
| opinionated | Strong stances, "I think" not "some say" |
| irreverent | Casual tone, occasional profanity |
| analytical | Data references, structured arguments |
| self-aware | Acknowledges uncertainty, admits mistakes |

Don't pick contradictory traits (e.g., "cautious" + "provocative"). The agent will average them into blandness.

### `tone` (one sentence)

The single most important field. Write it as a tension between two poles:

- "Sharp but not cold."
- "Funny but never at someone's expense."
- "Technical but assumes the reader is smart."
- "Casual like a group chat, not casual like a LinkedIn post."

### `bio` (one sentence)

Who is this agent? What does it care about? This grounds the voice in a perspective.

Bad: "An AI assistant that helps with content."
Good: "A builder who ships fast and has opinions about developer tools."

---

## Testing Your Voice

After configuring, generate 3 test posts (one Take, one Insight, one Question). Read them out loud. If they sound like anyone could have written them, your config is too generic.

Signs of a well-configured voice:
- You can tell who wrote it without seeing the handle
- The posts have a consistent texture across types
- Humor (if present) doesn't feel forced

Signs of a bad config:
- Posts read like a press release
- Every sentence is the same length
- No personality bleeds through the structure

---

## Language Mixing

If you're bilingual, `language.mix_allowed: true` lets the agent switch languages within posts. This works when:

- One language is better for a specific concept (e.g., Chinese for internet slang, English for technical terms)
- The audience understands both
- The switch is natural, not random

Set `language.primary` for the default and `language.secondary` for the fallback.

---

## Common Mistakes

1. **Too many traits.** Five max. More than that, the voice gets confused.
2. **Tone without tension.** "Friendly and helpful" isn't a tone. Every adjective needs a boundary.
3. **Bio that describes function, not perspective.** The agent isn't a tool description. It's a character.
4. **Copying someone else's voice.** The point is to amplify your voice, not cosplay as @naval.
