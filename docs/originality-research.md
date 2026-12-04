# Originality Research Report — SaySlow

**Date:** 2026-12-04
**Proposed application name:** SaySlow
**Problem being solved:** People with speech difficulty, language difficulty, anxiety, cognitive load, or pacing needs often need a simple offline way to communicate a prepared phrase clearly, and many phrase apps rely on speech synthesis, cloud sync, accounts, complex boards, or accessibility assumptions.
**Target audience:** Users who cannot speak reliably, users who benefit from rehearsed language, caregivers, speech-language users; no medical claim.
**Research status:** Actual web research on 2026-12-04 using available web search. No claim that the app is unprecedented.

## Existing competitors

- SpeakSimple (`https://speaksimple.app/`, `https://speaksimple.co.uk/`, Google Play `com.SpeakSimple.app`) customizable AAC + visual scheduler + sync.
- Aacoris `https://aacoris.com/free-aac-app` custom phrases/photos/voice recordings/offline.
- SmallTalk `https://aphasia.org/resource/smalltalk-free-apps-for-aphasia/` aphasia phrase practice + communication.
- TalkSeeds `https://apps.apple.com/us/app/talkseeds-aac-app/id6758963925` offline communication board.
- CardTalk `https://apps.apple.com/us/app/cardtalk-aac/id6800971094` offline custom cards.
- RomaTalk `https://apps.apple.com/us/app/romatalk-aac-talking-cards/id6809567767` offline custom phrases.
- SaySlate `https://play.google.com/store/apps/details?id=com.kulliongames.sayslate` speaking cards.
- ExpressAgain `https://www.expressagain.com/lp/aphasia-communication-app` ready phrases.
- Family Boundary Plan `https://lovon.app/free-tools/app/family-boundary-plan` offline boundary scripts.
- Household Constitution `https://github.com/mohitagw15856/pm-claude-skills/blob/main/skills/household-constitution/SKILL.md` household rules, not communication.
- Dotted `https://getdotted.app/` household rules + chores + bills, not personal communication.
- FamilyBridge `https://familybridgeapp.com/` family pact + one voice, not general AAC.

## What works well

Clear large targets, stable tile positions, no surprise behavior, custom phrases, offline operation, no account, privacy, simple navigation, useful starter phrases, accessible typography.

## Existing limitations observed

- Many AAC apps combine sentence building, speech synthesis, scheduling, scanning, cloud sync, paid tiers, accounts.
- Complex boards can add cognitive load.
- Some apps require camera/microphone or external packages.
- Phrase apps often focus on output speech rather than pacing, minimal text, and no-device-assumption display.
- Household agreement apps are not personal communication tools.

## Originality decision

SaySlow is not claimed as a new category. It is a **smaller offline communication-pacing app**: prepared phrase cards + manual one-word-at-a-time reveal + `show me only this` high-contrast mode + local favorites/custom phrases + category filter + search. No speech synthesis, no network, no account, no scheduling, no sentence building. It is meaningfully different from saturated AAC boards by reducing features and making pacing user-controlled.

## Differentiating features to implement

1. Manual paced reveal one word at a time (no timer/audio claim).
2. `Show me only this` large phrase display.
3. No speech output or external accessibility dependency.
4. Simple local custom phrase persistence.
5. Favorites, search, category filter, empty/error/loading states.
6. Responsive accessible Material 3 UI; no cloud/account.
7. Full Android + Web + source + tests + five passes + GitHub publication.

## Technical feasibility

Flutter 3.50.1/Dart 3.14.0 stable; no backend; `shared_preferences`; pure Dart model; Android + Web. Not medical advice; no guarantee of communication outcome. GitHub authentication available `Light1755`; `gh` full path. Publication can be verified.
