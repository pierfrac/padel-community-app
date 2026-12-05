# Onboarding and team game MVP

## Scope of this increment

This branch introduces the first mobile onboarding screen in Flutter. It is a UI preview only; it does not yet authenticate users, persist profiles, or write to the existing Google Sheets backend.

## Player profile

The onboarding form collects the same technical fields already used by the community prototype:

- Display name
- Skill level: Bronze, Silver, Silver-Gold, Gold, Gold+
- Playing side: Destro, Sinistro, Mancino, Indifferente

The field values are intended to map to the existing Apps Script profile contract:
- `skillLevel`
- `preferredSide` (`right`, `left`, `lefty`, `indifferent`)

Do not create a second player identity or a parallel skill taxonomy when connecting persistence.

## Three lightweight questions

The first draft uses these optional personality prompts:
1. Match mood: competitive battle / sport and laughs
2. Celebration: fist in the air / quiet smile
3. Court role: strategist / improviser

These answers are profile decoration and must not affect skill level, eligibility, gender composition, or the technical team-balancing algorithm unless a later product decision explicitly says so.

## Team draw and wheel of fortune

Planned next increment, not implemented in this commit:

- Admin-only entry point, protected by the existing trusted administrator authorization.
- Draw participants from the selected eligible player pool.
- Keep the draw reproducible and auditable: record the participant pool, draw timestamp, resulting teams, and administrator identity.
- Use the wheel as the animated presentation of a draw, not as the random-number generator itself.
- Validate team balance against the existing level and playing-side fields before presenting the result.
- Never silently alter a player's profile or registration during a draw.

## Integration and acceptance criteria

- Reuse Google identity and the existing profile contract.
- Persist the profile only after authentication and server-side validation.
- Do not expose admin controls based only on hiding a button in the UI.
- The onboarding page must be usable on narrow Android screens and remain iOS-compatible.
- Automated checks must cover required profile fields and the mapping of side/level values.
