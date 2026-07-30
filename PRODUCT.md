# Product

<!-- impeccable:product-schema 1 -->

## Platform

android

## Users

A small, closed friend group (~5 people) who train together and want to track workouts, follow structured plans, and see each other's progress. Everyone knows everyone — this is not a public or stranger-facing product.

## Product Purpose

A personal workout tracking app: log sets/reps/weight/time during a workout, follow multi-week training plans with per-set targets (reps, %1RM, RPE, progressive overload), track personal records, and share progress with the friend group via a private activity feed and leaderboards. Success means the group actually uses it in place of (or alongside) commercial trackers to log real workouts and stay motivated by seeing each other's activity.

## Positioning

Built primarily as a personal Flutter/Supabase learning project for the developer — feature parity with commercial apps (Strong, Hevy, etc.) is not the goal. Design and scope decisions should favor what's useful and enjoyable to build and use for this specific friend group over matching industry-standard fitness-app feature sets.

## Operating Context

- Sideloaded APK, Android only — never distributed via Play Store
- Used primarily during actual gym workouts to log sets in real time (`ActiveWorkoutScreen`), and at home/idle for browsing history, plans, and the social feed
- Small closed user base (~5 people) — all social features (feed, leaderboard, follows, PRs) are scoped to this trusted group, not a public network

## Capabilities and Constraints

- Android-only (no iOS, no web app beyond the existing Vercel-deployed build for convenience)
- No Play Store distribution — installed via sideloaded APK built locally
- Dark mode only — light mode was removed; `theme_mode` exists in the DB but is not read at runtime
- Supabase backend (Auth + Postgres + Realtime) shared across all users
- No dedicated design/accessibility requirements beyond standard Android touch-target and contrast practice — no specific low-vision, motor, or older-device constraints were flagged

## Brand Commitments

- App name: "Gym Team"
- Theme: dark, bold, gym-appropriate; 4 selectable accent seed colors (purple/blue/yellow/orange); custom SVG app icon with color variants
- No light mode — dark is the only supported and intended appearance

## Evidence on Hand

None (no testimonials, case studies, or external press — this is a private app for a friend group, not a marketed product). Future design work must not fabricate social proof, pricing, or claims.

## Product Principles

1. Optimize for the developer's learning and the friend group's actual enjoyment, not for competing feature-for-feature with commercial fitness apps.
2. Social features (feed, leaderboard, PRs, reactions) exist to motivate a known, trusted group of friends — never assume a public or stranger audience.
3. The in-workout logging experience is the core, highest-frequency use case — plans, social, and profile screens support it but shouldn't compete with it for design priority.
4. Keep the app dark-mode-only and Android-native in feel; don't introduce cross-platform or light-mode design debt.
