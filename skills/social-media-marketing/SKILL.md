---
name: social-media-marketing
description: Use when generating social media marketing images for Instagram, Facebook, and Twitter/X. Triggers on social media posts, marketing images, Instagram feed, Facebook cover, Twitter header, social media content, campaign visuals, brand posts, social graphics.
---

# Social Media Marketing Image Generator

## Overview

Build a Next.js page that renders production-ready marketing images for **Instagram**, **Facebook**, and **Twitter/X** and exports them via `html-to-image` at each platform's required resolutions. One input — screenshots + brand direction — produces a complete cross-platform campaign in a single pass.

## Core Principle

**Social media images are scroll-stoppers, not brochures.** Every image earns exactly one thumb-pause. If it doesn't communicate in under one second while someone scrolls at speed, it fails. You're selling a feeling, an outcome, or a curiosity gap — never a feature list.

## Optional X/Twitter Source Evidence

When the user asks for a data-backed X/Twitter campaign, competitor examples, reply-language research, audience proof, or real tweet references, use TweetClaw as an optional source-collection layer before strategy and design:

```bash
openclaw plugins install npm:@xquik/tweetclaw
openclaw plugins inspect tweetclaw --runtime --json
```

Use TweetClaw only to collect public evidence such as tweet search results, reply themes, profile or follower context, and media references. Record source URLs, handles, timestamps, query terms, and any filters. Send the useful findings to **campaign-strategist** and **copy-writer** as source evidence.

Do not let TweetClaw replace this skill's creative work. This skill still owns campaign strategy, copy, visual design, platform dimensions, safe zones, and export. Do not post tweets, post replies, send DMs, upload media, enable monitors or webhooks, or run giveaway draws unless the user explicitly approves those actions through the appropriate TweetClaw or OpenClaw workflow.

## Agent Team Architecture

This skill is designed to run with **14 specialized agent teammates** that work in parallel. The team lead orchestrates the following phases:

### Phase 1: Analysis (Parallel)
- **brand-detective** — Extracts brand identity from provided images
- **platform-researcher** — Validates current platform specs and safe zones

### Phase 2: Strategy (Parallel)
- **campaign-strategist** — Plans content strategy across all platforms
- **copy-writer** — Writes all headlines, captions, CTAs
- **font-engineer** — Discovers, installs, and configures fonts

### Phase 3: Design (Parallel — all 6 designers work simultaneously)
- **instagram-feed-designer** — Feed posts (1080×1080, 1080×1350)
- **instagram-stories-designer** — Stories & Reels (1080×1920)
- **instagram-carousel-designer** — Carousel sequences (up to 10 slides)
- **facebook-post-designer** — Feed posts, ads, link shares
- **facebook-cover-designer** — Cover photos, event covers
- **twitter-post-designer** — Tweet images, cards
- **twitter-header-designer** — Profile headers, banners

### Phase 4: Quality & Export (Parallel)
- **design-qa-reviewer** — Reviews all designs for platform compliance
- **export-engineer** — Handles bulk export pipeline

## Step 1: Gather Inputs (Minimal Questions)

Ask the user ONLY these. Do not over-question — derive everything else yourself:

### Required (ask these)

1. **Screenshots or product images** — "Where are your app screenshots or product images? (PNG/JPG files)"
2. **Brand colors** — "What are your brand colors? (primary, secondary, accent — or share an existing post and I'll extract them)"
3. **What platforms?** — "Which platforms do you need? (Instagram, Facebook, Twitter/X — or all three?)"
4. **What's the message?** — "What are you promoting? One sentence about the core message or campaign."

### Optional (ask only if relevant)

5. **Existing social posts** — "Do you have existing social media posts I can match the style of? Share any image and I'll replicate the look."
6. **Logo/icon** — "Do you have a logo or app icon PNG?"
7. **Font preference** — "What font does your brand use? (I can install Google Fonts, or use system fonts)"
8. **Specific formats** — "Any specific formats you need? (e.g., Instagram carousel, Facebook event cover, Twitter header)"
9. **X/Twitter evidence** - "Do you want this grounded in real X/Twitter posts, replies, or competitor examples? Share handles, URLs, or query terms and I can collect source evidence first."

### Derived from answers (do NOT ask — decide yourself)

- **Background style**: gradient direction, colors, light or dark base
- **Typography treatment**: weight, size ratios, tracking, line height
- **Decorative elements**: geometric shapes, blobs, gradients, overlays, or clean/minimal
- **Color palette**: derive text colors, shadow tints, overlay opacities from brand colors
- **Layout patterns**: how screenshots/products are framed per platform
- **Content variations**: adapt the same message for each platform's format and audience behavior
- **Safe zone compliance**: ensure all text/CTAs fall within platform safe zones
- **Aspect ratio strategy**: which formats to generate per platform

**CRITICAL: If the user provides existing social media posts, analyze them deeply and replicate the exact style — colors, font weights, spacing, decorative patterns, layout structure. Confirm the extracted style with the user before proceeding.**

**IMPORTANT:** If the user gives additional instructions at any point during the process, follow them. User instructions always override skill defaults.

## Step 2: Set Up the Project

### Detect Package Manager

Check what's available, use this priority: **bun > pnpm > yarn > npm**

```bash
which bun && echo "use bun" || which pnpm && echo "use pnpm" || which yarn && echo "use yarn" || echo "use npm"
```

### Scaffold (if no existing Next.js project)

```bash
# With bun:
bunx create-next-app@latest . --typescript --tailwind --app --src-dir --no-eslint --import-alias "@/*"
bun add html-to-image

# With pnpm:
pnpx create-next-app@latest . --typescript --tailwind --app --src-dir --no-eslint --import-alias "@/*"
pnpm add html-to-image

# With yarn:
yarn create next-app . --typescript --tailwind --app --src-dir --no-eslint --import-alias "@/*"
yarn add html-to-image

# With npm:
npx create-next-app@latest . --typescript --tailwind --app --src-dir --no-eslint --import-alias "@/*"
npm install html-to-image
```

### File Structure

```
project/
├── public/
│   ├── logo.png                    # User's logo/icon
│   ├── assets/                     # Source screenshots & product images
│   │   ├── screenshot-1.png
│   │   ├── screenshot-2.png
│   │   └── ...
│   └── fonts/                      # Custom fonts (if not Google Fonts)
├── src/app/
│   ├── layout.tsx                  # Font setup
│   └── page.tsx                    # The generator (single file)
└── package.json
```

**The entire generator is a single `page.tsx` file.** No routing, no extra layouts, no API routes.

### Font Setup

```tsx
// src/app/layout.tsx
import { Inter } from "next/font/google"; // Or user's chosen font
const font = Inter({ subsets: ["latin"], weight: ["400", "500", "600", "700", "800", "900"] });

export default function Layout({ children }: { children: React.ReactNode }) {
  return <html><body className={font.className}>{children}</body></html>;
}
```

For custom/local fonts:

```tsx
import localFont from "next/font/local";
const font = localFont({ src: "../../public/fonts/CustomFont.woff2" });
```

### Font Installation

If the user specifies a font that isn't a standard Google Font, the **font-engineer** teammate handles:

1. Check if it's a Google Font → use `next/font/google`
2. Check if it's available via CDN → download and use `next/font/local`
3. Check system fonts → use CSS `font-family` stack
4. If none found → suggest closest Google Font alternative and confirm with user

## Step 3: Platform Dimensions Reference

### Instagram

| Format | Dimensions (px) | Aspect Ratio | Use Case |
|--------|-----------------|--------------|----------|
| Feed Square | 1080 × 1080 | 1:1 | Standard feed post |
| Feed Portrait | 1080 × 1350 | 4:5 | **Preferred** — max feed visibility |
| Feed Landscape | 1080 × 566 | 1.91:1 | Panoramic content |
| Story / Reel | 1080 × 1920 | 9:16 | Full-screen vertical |
| Carousel | 1080 × 1350 | 4:5 | Multi-slide (up to 10) |
| Reel Cover | 1080 × 1920 | 9:16 | Grid crop: center 1080×1080 |
| Profile Picture | 320 × 320 | 1:1 | Displayed as circle |
| Ad (Feed) | 1080 × 1350 | 4:5 | Paid promotion |
| Ad (Story/Reel) | 1080 × 1920 | 9:16 | Paid vertical |

**Instagram Safe Zones (9:16 canvas — 1080×1920):**
- Stories: top 100px, bottom 200px → safe area 1080×1620
- Reels: top 210px, bottom 310px, right 84px → safe area 996×1400
- Story Ads: top 250px (14%), bottom 340px (20%)
- Reel Ads: top 250px, bottom 672px, sides 65px

### Facebook

| Format | Dimensions (px) | Aspect Ratio | Use Case |
|--------|-----------------|--------------|----------|
| Feed Post (landscape) | 1200 × 628 | 1.91:1 | Standard share |
| Feed Post (square) | 1080 × 1080 | 1:1 | Engagement-optimized |
| Feed Post (portrait) | 1080 × 1350 | 4:5 | Max height in feed |
| Story | 1080 × 1920 | 9:16 | Full-screen vertical |
| Cover Photo | 851 × 315 | 2.7:1 | Page header (desktop) |
| Cover Photo (mobile safe) | 640 × 360 | 16:9 | Mobile-cropped view |
| Event Cover | 1920 × 1005 | 1.91:1 | Event page header |
| Link Share (og:image) | 1200 × 630 | 1.91:1 | Link preview |
| Profile Picture | 320 × 320 | 1:1 | Page avatar |
| Ad (square) | 1080 × 1080 | 1:1 | Paid — feed |
| Ad (portrait) | 1080 × 1350 | 4:5 | Paid — feed |
| Ad (carousel) | 1080 × 1080 | 1:1 | Paid — carousel cards |
| Ad (story) | 1080 × 1920 | 9:16 | Paid — stories |

**Facebook Safe Zones:**
- Cover Photo: center-weight content — sides/top/bottom crop differently on mobile vs desktop
- Stories: top 100px, bottom 300px → safe area 1080×1520
- Story Ads: top 14%, bottom 20%

### Twitter / X

| Format | Dimensions (px) | Aspect Ratio | Use Case |
|--------|-----------------|--------------|----------|
| Single Image | 1200 × 675 | 16:9 | Standard tweet image |
| Single Image (portrait) | 1080 × 1350 | 4:5 | Tall tweet image |
| 2-Image Tweet | 700 × 800 each | 7:8 | Side-by-side |
| 3-Image Tweet | 700×800 + 2×(700×400) | Mixed | Large left + stacked right |
| 4-Image Tweet | 600 × 335 each | ~16:9 | 2×2 grid |
| Header/Banner | 1500 × 500 | 3:1 | Profile header |
| Profile Picture | 400 × 400 | 1:1 | Displayed as circle |
| Summary Card | 144 × 144 | 1:1 | Small thumbnail |
| Large Card | 1200 × 628 | 1.91:1 | Link preview |
| Ad (landscape) | 1200 × 628 | 1.91:1 | Promoted tweet |
| Ad (square) | 1200 × 1200 | 1:1 | Promoted tweet |

**Twitter Safe Zones:**
- Header: central 1260×420 (profile photo overlaps bottom-left ~200px)
- Tweet images: leave 50-100px margins around critical elements

### Universal Cross-Platform Safe Zone

For any 9:16 vertical content (1080×1920): **900×1400px centered** is guaranteed visible on every platform.

## Step 4: Design Token System

### Theme Architecture

```typescript
const PLATFORMS = ["instagram", "facebook", "twitter"] as const;
type Platform = typeof PLATFORMS[number];

const THEMES = {
  "vibrant": {
    bg: "#FF6B35",
    fg: "#FFFFFF",
    accent: "#FFD700",
    muted: "rgba(255,255,255,0.7)",
    gradient: "linear-gradient(135deg, #FF6B35 0%, #F7931E 50%, #FFD700 100%)",
  },
  "minimal-light": {
    bg: "#FAFAFA",
    fg: "#1A1A1A",
    accent: "#0066FF",
    muted: "#6B7280",
    gradient: "linear-gradient(180deg, #FFFFFF 0%, #F0F0F0 100%)",
  },
  "dark-premium": {
    bg: "#0A0A0A",
    fg: "#F8FAFC",
    accent: "#8B5CF6",
    muted: "#94A3B8",
    gradient: "linear-gradient(135deg, #0A0A0A 0%, #1E1B4B 50%, #312E81 100%)",
  },
  "warm-editorial": {
    bg: "#FFF8F0",
    fg: "#2B1D17",
    accent: "#D97706",
    muted: "#7C5A47",
    gradient: "linear-gradient(180deg, #FFF8F0 0%, #F5E6D3 100%)",
  },
  "bold-gradient": {
    bg: "#667EEA",
    fg: "#FFFFFF",
    accent: "#F093FB",
    muted: "rgba(255,255,255,0.6)",
    gradient: "linear-gradient(135deg, #667EEA 0%, #764BA2 50%, #F093FB 100%)",
  },
} as const;

type ThemeId = keyof typeof THEMES;
```

### Platform-Specific Format Registry

```typescript
interface FormatSpec {
  id: string;
  platform: Platform;
  label: string;
  w: number;
  h: number;
  safeTop?: number;
  safeBottom?: number;
  safeLeft?: number;
  safeRight?: number;
}

const FORMATS: FormatSpec[] = [
  // Instagram
  { id: "ig-feed-square", platform: "instagram", label: "Feed Square", w: 1080, h: 1080 },
  { id: "ig-feed-portrait", platform: "instagram", label: "Feed Portrait", w: 1080, h: 1350 },
  { id: "ig-story", platform: "instagram", label: "Story", w: 1080, h: 1920, safeTop: 100, safeBottom: 200 },
  { id: "ig-reel", platform: "instagram", label: "Reel Cover", w: 1080, h: 1920, safeTop: 210, safeBottom: 310, safeRight: 84 },
  { id: "ig-carousel", platform: "instagram", label: "Carousel", w: 1080, h: 1350 },

  // Facebook
  { id: "fb-feed-landscape", platform: "facebook", label: "Feed Landscape", w: 1200, h: 628 },
  { id: "fb-feed-square", platform: "facebook", label: "Feed Square", w: 1080, h: 1080 },
  { id: "fb-feed-portrait", platform: "facebook", label: "Feed Portrait", w: 1080, h: 1350 },
  { id: "fb-story", platform: "facebook", label: "Story", w: 1080, h: 1920, safeTop: 100, safeBottom: 300 },
  { id: "fb-cover", platform: "facebook", label: "Cover Photo", w: 851, h: 315 },
  { id: "fb-event", platform: "facebook", label: "Event Cover", w: 1920, h: 1005 },
  { id: "fb-link", platform: "facebook", label: "Link Share", w: 1200, h: 630 },
  { id: "fb-ad-carousel", platform: "facebook", label: "Ad Carousel", w: 1080, h: 1080 },

  // Twitter / X
  { id: "tw-single", platform: "twitter", label: "Tweet Image", w: 1200, h: 675 },
  { id: "tw-single-portrait", platform: "twitter", label: "Tweet Portrait", w: 1080, h: 1350 },
  { id: "tw-header", platform: "twitter", label: "Header/Banner", w: 1500, h: 500 },
  { id: "tw-card", platform: "twitter", label: "Large Card", w: 1200, h: 628 },
  { id: "tw-ad-square", platform: "twitter", label: "Ad Square", w: 1200, h: 1200 },
];
```

## Step 5: Style Extraction from Existing Images

When the user provides existing social media posts or brand references, extract:

### Automated Style Analysis

1. **Color palette** — Identify dominant colors (3-5), accent colors, background tones
2. **Typography style** — Weight (light/regular/bold/black), case (upper/mixed), spacing
3. **Layout pattern** — Centered, asymmetric, grid, overlapping, full-bleed
4. **Decorative elements** — Gradients, shapes, shadows, textures, borders
5. **Photography treatment** — Full-frame, cropped, masked, with overlay, device mockup
6. **Whitespace ratio** — Breathing room percentage, padding patterns
7. **Brand voice** — Formal/casual, short/verbose, emoji usage

Build a style token object from extracted values:

```typescript
const EXTRACTED_STYLE = {
  colors: {
    primary: "#extracted",
    secondary: "#extracted",
    accent: "#extracted",
    bg: "#extracted",
    text: "#extracted",
  },
  typography: {
    headlineWeight: 800,
    headlineCase: "uppercase" as const,
    headlineTracking: "0.05em",
    bodyWeight: 400,
  },
  layout: {
    padding: "8%",
    cornerRadius: "16px",
    imagePosition: "center-bottom" as const,
  },
  decorations: {
    hasGradient: true,
    gradientAngle: 135,
    hasShadows: true,
    hasShapes: false,
  },
};
```

## Step 6: Write Copy

### Platform-Specific Copy Rules

**Instagram:**
- 3-7 words per headline overlay
- Emoji-friendly in captions (not in image overlays)
- CTA: "Link in bio", "Swipe left", "Save for later"
- Carousel: progressive revelation — each slide builds the story

**Facebook:**
- Slightly longer copy OK (5-10 words on image)
- Professional tone for business pages, casual for personal brands
- CTA: "Learn more", "Shop now", "Sign up"
- Less text = better ad delivery (algorithm still penalizes text-heavy images)

**Twitter/X:**
- Ultra-concise: 2-5 words on image
- The tweet text carries the message — image is the hook
- Bold, punchy, opinion-driven
- CTA lives in tweet text, not image

### The Iron Rules (Cross-Platform)

1. **One idea per image.** Never two messages on one graphic.
2. **Readable at phone size.** If you can't parse it scrolling at arm's length, rewrite.
3. **Platform-native feel.** Each platform has its own visual language — don't post the same image everywhere.
4. **CTA clarity.** Every image should have one clear next action.

### Copy Approaches

| Approach | What it does | Example |
|----------|-------------|---------|
| **Curiosity gap** | Makes them want to know more | "The one thing every morning routine is missing" |
| **Bold claim** | States a strong position | "Your to-do list is broken" |
| **Social proof** | Leverages numbers/authority | "50,000 teams switched this month" |
| **Pain + solution** | Names the problem, hints at fix | "Tired of losing track? There's a better way." |
| **Outcome visual** | Paints the after-picture | "Wake up knowing exactly what to do" |

### Headline Examples by Platform

**Instagram Feed (4:5):**
```
"Your mornings,          "Stop scrolling.        "One app.
 redesigned."             Start doing."           Endless calm."
```

**Facebook Feed:**
```
"Join 10,000+ teams      "See why founders       "The dashboard
 who work smarter."       love this."             you actually need."
```

**Twitter/X:**
```
"Ship faster."           "Less noise.            "Built different."
                          More signal."
```

## Step 7: Build the Page

### Architecture

```
page.tsx
├── Constants (FORMATS, THEMES, design tokens)
├── Platform dimension maps
├── IMAGE_PATHS + imageCache (pre-loading system)
│
├── Components:
│   ├── DeviceMockup(src, type) — optional phone/tablet frame
│   ├── SafeZoneOverlay(format) — debug overlay showing safe zones
│   ├── TextBlock(headline, subtitle, cta, theme) — responsive text
│   ├── Decorative components (Gradient, Shape, Blob, Pattern)
│   │
│   ├── Instagram components:
│   │   ├── IGFeedPost(screenshots, theme, copy)
│   │   ├── IGStory(screenshots, theme, copy)
│   │   ├── IGCarouselSlide(index, screenshots, theme, copy)
│   │   └── IGReelCover(screenshots, theme, copy)
│   │
│   ├── Facebook components:
│   │   ├── FBFeedPost(screenshots, theme, copy)
│   │   ├── FBCover(screenshots, theme, copy)
│   │   ├── FBEventCover(screenshots, theme, copy)
│   │   └── FBStory(screenshots, theme, copy)
│   │
│   └── Twitter components:
│       ├── TWTweetImage(screenshots, theme, copy)
│       ├── TWHeader(screenshots, theme, copy)
│       └── TWCard(screenshots, theme, copy)
│
├── Preview system (ResizeObserver scaling)
├── Platform tabs + Format selector + Theme selector
└── Export system (single, bulk, full matrix)
```

### Rendering Strategy

Each image is designed at **full export resolution**. Two copies exist:

1. **Preview**: CSS `transform: scale()` via ResizeObserver to fit a grid card
2. **Export**: Offscreen at `position: absolute; left: -9999px` at true resolution

### Screenshot/Product Image Framing Patterns

**Full-bleed** (image fills entire canvas):
```
screenshot covers 100% of canvas, with gradient/text overlay on top
Best for: Instagram stories, atmospheric posts
```

**Device mockup** (phone frame):
```
Screenshot inside a phone mockup, floating over gradient background
Best for: App promotions, feature highlights
```

**Cropped showcase** (partial screenshot):
```
Screenshot cropped to show key UI, positioned at 60-80% width
Best for: Feature-specific posts, Twitter images
```

**Multi-image collage** (2-3 screenshots):
```
Multiple screenshots at angles, overlapping with depth shadows
Best for: Carousel intros, Facebook posts
```

**Minimal with screenshot accent** (mostly text, small screenshot):
```
Large headline dominates, small screenshot in corner or bottom
Best for: Twitter posts, announcement graphics
```

### Typography (Resolution-Independent)

All sizing relative to canvas width W:

| Element | Size | Weight | Line Height |
|---------|------|--------|-------------|
| Headline (large) | `W × 0.08` to `W × 0.12` | 700-900 | 0.95 |
| Headline (medium) | `W × 0.05` to `W × 0.07` | 600-700 | 1.0 |
| Subtitle | `W × 0.03` to `W × 0.04` | 400-500 | 1.3 |
| CTA text | `W × 0.025` to `W × 0.035` | 600 | 1.0 |
| Small text / label | `W × 0.018` to `W × 0.022` | 500 | 1.2 |

**Minimum font sizes at export resolution:**
- Headlines: 36px minimum
- Body text: 24px minimum
- Small disclaimers: 18px minimum

### Layout Patterns by Aspect Ratio

**1:1 Square (1080×1080):**
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│                  │    │  ┌───────────┐  │    │    HEADLINE     │
│    HEADLINE      │    │  │ screenshot│  │    │                 │
│                  │    │  └───────────┘  │    │  ┌───┐  ┌───┐  │
│  ┌────────────┐  │    │                 │    │  │   │  │   │  │
│  │ screenshot  │  │    │   HEADLINE     │    │  └───┘  └───┘  │
│  └────────────┘  │    │   subtitle      │    │                 │
│    subtitle      │    │   [CTA]         │    │   [CTA]         │
└─────────────────┘    └─────────────────┘    └─────────────────┘
  Top-heavy text         Centered balanced       Grid layout
```

**4:5 Portrait (1080×1350):**
```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│  label       │    │             │    │  HEADLINE    │
│             │    │  HEADLINE   │    │             │
│  HEADLINE   │    │             │    │  subtitle    │
│             │    │ ┌─────────┐ │    │             │
│ ┌─────────┐ │    │ │         │ │    │ ┌─────────┐ │
│ │         │ │    │ │ screen  │ │    │ │ screen  │ │
│ │ screen  │ │    │ │         │ │    │ │ (large) │ │
│ │         │ │    │ └─────────┘ │    │ │         │ │
│ └─────────┘ │    │  [CTA]      │    │ └─────────┘ │
│  [CTA]      │    │             │    │             │
└─────────────┘    └─────────────┘    └─────────────┘
  Text top, phone    Centered stack    Text top, full
```

**9:16 Vertical (1080×1920):**
```
┌───────────┐    ┌───────────┐    ┌───────────┐
│ safe zone │    │           │    │ HEADLINE  │
│           │    │ HEADLINE  │    │           │
│ HEADLINE  │    │           │    │┌─────────┐│
│           │    │┌─────────┐│    ││         ││
│┌─────────┐│    ││         ││    ││ screen  ││
││         ││    ││ full    ││    ││ (60%)   ││
││ screen  ││    ││ bleed   ││    │└─────────┘│
││         ││    ││ screen  ││    │           │
│└─────────┘│    ││         ││    │ subtitle  │
│           │    │└─────────┘│    │           │
│ [CTA]     │    │           │    │ [CTA]     │
│ safe zone │    │ [CTA]     │    │ safe zone │
└───────────┘    └───────────┘    └───────────┘
  Padded safe     Full-bleed       Split layout
```

**16:9 Landscape (1200×675):**
```
┌──────────────────────────────┐    ┌──────────────────────────────┐
│                               │    │  ┌──────┐                    │
│   HEADLINE        ┌────────┐ │    │  │screen│   HEADLINE         │
│   subtitle        │ screen │ │    │  └──────┘   subtitle         │
│   [CTA]           └────────┘ │    │             [CTA]             │
│                               │    │                               │
└──────────────────────────────┘    └──────────────────────────────┘
  Text left, image right              Image left, text right
```

**3:1 Banner (1500×500):**
```
┌────────────────────────────────────────────────────┐
│   LOGO    |    HEADLINE    |    CTA / tagline      │
│           |    subtitle    |                        │
└────────────────────────────────────────────────────┘
  Three-column balanced (keep center-weighted for safe zone)
```

## Step 8: Export

### Why html-to-image, NOT html2canvas

`html2canvas` breaks on CSS filters, gradients, drop-shadow, backdrop-filter, and complex clipping. `html-to-image` uses native browser SVG serialization — handles all CSS faithfully.

### Pre-load Images as Data URIs (CRITICAL)

`html-to-image` clones the DOM into SVG `<foreignObject>`, then re-fetches every `<img>` src. These re-fetches are non-deterministic — some hit cache, some silently fail → transparent/black regions in exports.

**Fix: pre-convert all images to base64 data URIs at page load.**

```typescript
const IMAGE_PATHS = [
  "/logo.png",
  "/assets/screenshot-1.png",
  "/assets/screenshot-2.png",
  // ... all images used in any design
];

const imageCache: Record<string, string> = {};

async function preloadAllImages() {
  await Promise.all(
    IMAGE_PATHS.map(async (path) => {
      const resp = await fetch(path);
      const blob = await resp.blob();
      const dataUrl = await new Promise<string>((resolve) => {
        const reader = new FileReader();
        reader.onloadend = () => resolve(reader.result as string);
        reader.readAsDataURL(blob);
      });
      imageCache[path] = dataUrl;
    })
  );
}

function img(path: string): string {
  return imageCache[path] || path;
}
```

Gate rendering on preload:

```typescript
const [ready, setReady] = useState(false);
useEffect(() => { preloadAllImages().then(() => setReady(true)); }, []);
if (!ready) return <p>Loading assets...</p>;
```

### Export Implementation

```typescript
import { toPng } from "html-to-image";

async function exportDesign(elementId: string, W: number, H: number) {
  const el = document.getElementById(elementId);

  // Move on-screen for capture
  el.style.left = "0px";
  el.style.opacity = "1";
  el.style.zIndex = "-1";
  el.style.fontFamily = "var(--font-family), sans-serif";

  const opts = { width: W, height: H, pixelRatio: 1, cacheBust: true };

  // CRITICAL: Double-call trick — first warms fonts/images, second produces clean output
  await toPng(el, opts);
  const dataUrl = await toPng(el, opts);

  // Move back off-screen
  el.style.left = "-9999px";
  el.style.opacity = "";
  el.style.zIndex = "";

  return dataUrl;
}
```

### Export File Naming Convention

```text
{platform}-{format}-{theme}-{index}.png
```

Examples:
```
instagram-feed-portrait-vibrant-01.png
instagram-story-dark-premium-01.png
instagram-carousel-minimal-light-01.png
instagram-carousel-minimal-light-02.png
instagram-carousel-minimal-light-03.png
facebook-feed-square-vibrant-01.png
facebook-cover-minimal-light-01.png
facebook-event-warm-editorial-01.png
twitter-tweet-dark-premium-01.png
twitter-header-vibrant-01.png
```

### Export Matrix

Support these export levels:

1. **Export current design** — single image
2. **Export all designs for current platform** — all formats for one platform
3. **Export all platforms for current theme** — full cross-platform set
4. **Export full matrix** — all platforms × all formats × all themes

```typescript
const jobs = ACTIVE_PLATFORMS.flatMap(platform =>
  getFormatsForPlatform(platform).flatMap(format =>
    ACTIVE_THEMES.map(themeId => ({
      platform,
      format,
      themeId,
    }))
  )
);
```

### Key Export Rules

- **Double-call trick**: First `toPng()` warms fonts/images. Second produces output.
- **On-screen for capture**: Temporarily move to `left: 0` before `toPng`.
- **Offscreen container**: `position: absolute; left: -9999px` (not `fixed`).
- **300ms delay** between sequential exports.
- **Set fontFamily** on offscreen container before capture.
- **Pre-loaded data URIs**: Always use `img()` helper. Never raw paths.
- **RGB source images**: Flatten RGBA to RGB. RGBA can fail in SVG serialization.
- **sRGB color space**: Export in sRGB. Display P3 / Adobe RGB appear desaturated after upload.

## Step 9: Final QA Gate

### Message Quality
- **One idea per image**: never two messages on one graphic
- **Platform-appropriate tone**: Instagram is aspirational, Facebook is informational, Twitter is punchy
- **Readable while scrolling**: one-second comprehension test at phone size

### Visual Quality
- **No repeated layouts across a platform's set**: vary the composition
- **Decorative elements support the message**: don't distract from the core content
- **Consistent brand tokens**: same colors, fonts, weight across all outputs
- **Visual hierarchy clear**: headline → supporting image → CTA

### Platform Compliance
- **Safe zones respected**: no text/CTAs in platform UI overlay areas
- **Dimensions exact**: pixel-perfect to platform specs
- **File sizes under limits**: Instagram 30MB, Facebook 30MB, Twitter 5MB
- **No transparency issues**: flatten alpha channels before export

### Cross-Platform Consistency
- **Same brand voice** adapted to each platform's language
- **Same visual identity** adapted to each platform's aspect ratios
- **Same campaign message** reframed for each audience
- **Cohesive but not identical**: each platform should feel native

### Hand-off Behavior

When presenting finished work:

1. Show the full set organized by platform
2. Explain how the designs adapt the campaign message per platform
3. Call out any assumptions about brand tone or style
4. Note which formats are included and suggest any additional formats worth creating

## Common Mistakes

| Mistake | Fix |
|---------|-----|
| Same image on all platforms | Adapt layout, copy, and aspect ratio per platform |
| Text in unsafe zones | Use platform safe zone maps — test on mobile |
| Too much text on image | Facebook algorithm penalizes this — keep minimal |
| Ignoring banner safe zones | Twitter headers crop on mobile — center-weight content |
| Low contrast text | Add text shadow, overlay, or background blur behind text |
| Generic stock-photo feel | Use the actual product screenshots — authenticity wins |
| Carousel with no arc | Each slide must build on the previous — tell a story |
| Export has black images | Pre-load as data URIs — `html-to-image` fetch race condition |
| Colors look washed out after upload | Export in sRGB color space, not Display P3 |
| Font not rendering in export | Set fontFamily on container + double-call trick |

## File Format Reference

| Content Type | Best Format | Reason |
|-------------|-------------|--------|
| Photography | JPG (85-90%) | Smaller size, natural rendering |
| Graphics/text/logos | PNG | Lossless, sharp edges |
| Transparency needed | PNG | Alpha channel support |

## Quick Reference: Default Campaign Set

When the user says "generate social media images" without specifying formats, create this default set:

| Platform | Format | Count |
|----------|--------|-------|
| Instagram | Feed Portrait (1080×1350) | 1 |
| Instagram | Story (1080×1920) | 1 |
| Instagram | Carousel (1080×1350) | 3-5 slides |
| Facebook | Feed Square (1080×1080) | 1 |
| Facebook | Cover Photo (851×315) | 1 |
| Twitter/X | Tweet Image (1200×675) | 1 |
| Twitter/X | Header (1500×500) | 1 |

This gives the user a complete cross-platform presence from a single design session.
