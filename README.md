# Social Media Marketing Image Generator

A skill for AI-powered coding agents (Claude Code, Cursor, Windsurf, etc.) that generates production-ready marketing images for **Instagram**, **Facebook**, and **Twitter/X** from just a few screenshots.

One input. Every platform. Full campaign in one shot.

## What it does

- Takes your app screenshots or product images as input
- **Extracts brand identity automatically** from existing images (colors, fonts, style)
- Generates campaign images for all three platforms simultaneously
- Handles all dimensions, safe zones, and format requirements per platform
- Writes platform-specific marketing copy (aspirational for IG, informational for FB, punchy for X)
- Installs and configures fonts automatically
- Exports pixel-perfect PNGs ready to upload

## Supported formats

### Instagram
| Format | Resolution |
|--------|-----------|
| Feed Portrait | 1080 × 1350 |
| Feed Square | 1080 × 1080 |
| Story / Reel | 1080 × 1920 |
| Carousel (up to 10 slides) | 1080 × 1350 |
| Reel Cover | 1080 × 1920 |

### Facebook
| Format | Resolution |
|--------|-----------|
| Feed Square | 1080 × 1080 |
| Feed Landscape | 1200 × 628 |
| Feed Portrait | 1080 × 1350 |
| Cover Photo | 851 × 315 |
| Event Cover | 1920 × 1005 |
| Story | 1080 × 1920 |
| Link Share | 1200 × 630 |

### Twitter / X
| Format | Resolution |
|--------|-----------|
| Tweet Image | 1200 × 675 |
| Tweet Portrait | 1080 × 1350 |
| Header / Banner | 1500 × 500 |
| Large Card | 1200 × 628 |
| Ad Square | 1200 × 1200 |

## Install

### Using npx skills (recommended)

```bash
npx skills add emreisik95/social-media-marketing
```

Works with Claude Code, Cursor, Windsurf, OpenCode, Codex, and [40+ other agents](https://github.com/vercel-labs/skills#available-agents).

Install globally:

```bash
npx skills add emreisik95/social-media-marketing -g
```

Install for a specific agent:

```bash
npx skills add emreisik95/social-media-marketing -a claude-code
```

### Manual

```bash
git clone https://github.com/emreisik95/social-media-marketing ~/.claude/skills/social-media-marketing
```

## Usage

Once installed, the skill triggers automatically when you ask your agent to:

- Generate social media posts
- Create Instagram / Facebook / Twitter images
- Build a social media campaign
- Create marketing images for my app

```
> Generate social media marketing images for my app
```

### Agent Team Mode (14 specialized teammates)

For the best results, enable agent teams and let 14 specialized teammates work in parallel:

```bash
# Enable agent teams
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1
```

```
> Create a full social media campaign using the agent team
```

### Optional X/Twitter Source Evidence

For X/Twitter campaigns that need real audience language, competitor examples, replies, or proof points, collect source evidence before the design phase with TweetClaw:

```bash
openclaw plugins install npm:@xquik/tweetclaw
openclaw plugins inspect tweetclaw --runtime --json
```

Use TweetClaw for public tweet search, reply search, profile or follower context, and media references. Keep publishing, replies, DMs, media upload, monitors, webhooks, and giveaway draws outside this image-generation skill unless the user separately approves those actions in TweetClaw or OpenClaw.

#### The 14 teammates

| Phase | Teammate | Role |
|-------|----------|------|
| Analysis | `brand-detective` | Extracts brand identity from your images |
| Analysis | `platform-researcher` | Validates platform specs & safe zones |
| Strategy | `campaign-strategist` | Plans cross-platform content strategy |
| Strategy | `copy-writer` | Writes platform-specific headlines & CTAs |
| Strategy | `font-engineer` | Font discovery, installation, configuration |
| Design | `instagram-feed-designer` | Feed posts (1:1, 4:5) |
| Design | `instagram-stories-designer` | Stories & Reels (9:16) |
| Design | `instagram-carousel-designer` | Multi-slide carousels |
| Design | `facebook-post-designer` | Feed posts, ads, link shares |
| Design | `facebook-cover-designer` | Cover photos, event covers |
| Design | `twitter-post-designer` | Tweet images, cards |
| Design | `twitter-header-designer` | Profile headers & banners |
| QA | `export-engineer` | Bulk export pipeline |
| QA | `design-qa-reviewer` | Quality assurance gate |

The team works in 4 parallel phases: **Analysis → Strategy → Design → QA/Export**

## Example prompts

### Quick campaign

```text
Generate social media images for my productivity app.
Here are my screenshots. Match the brand style.
I need Instagram feed + stories, Facebook cover, and a Twitter header.
```

### Full campaign with style

```text
Create a full social media campaign for my fitness app.
Brand colors: #FF6B35 (orange) and #1A1A1A (dark).
I need Instagram carousel + stories, Facebook posts + cover, Twitter images + header.
Bold, energetic style with gradient backgrounds.
```

### Style matching

```text
Create posts that match the style of our existing social media.
Here are our current posts — replicate the exact look and feel.
Generate everything for Instagram, Facebook, and Twitter.
```

### Minimal input (one-shot)

```text
Here are 3 screenshots of my app. Generate social media images for all platforms.
```

## How it works

1. **You provide**: A few screenshots + optionally brand colors / font / existing posts
2. **Brand detective** analyzes your images → extracts colors, typography, mood
3. **Campaign strategist** plans which formats to create per platform
4. **Copy writer** writes platform-specific headlines and CTAs
5. **7 designers** build all formats in parallel (each one is a platform specialist)
6. **QA reviewer** validates safe zones, dimensions, brand consistency
7. **Export engineer** produces pixel-perfect PNGs with correct naming

All powered by a single `page.tsx` in a Next.js project using `html-to-image` for export.

## Tech stack

| Dependency | Purpose |
|-----------|---------|
| Next.js | Dev server + static image serving |
| TypeScript | Type safety |
| Tailwind CSS | Styling |
| html-to-image | PNG export at exact resolutions |

## Key principles

- **Scroll-stoppers, not brochures** — every image earns one thumb-pause
- **Platform-native feel** — each platform has its own visual language
- **One-shot generation** — minimal questions, maximum output
- **Style replication** — provide existing posts and we match them exactly
- **Safe zone compliance** — text never overlaps platform UI elements

## Requirements

- Node.js 18+
- One of: bun, pnpm, yarn, or npm
- For agent teams: Claude Code v2.1.32+ with `CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1`

## License

MIT
