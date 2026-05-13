# Briscas Rogue

An iOS SwiftUI prototype for a roguelike recreation of the Puerto Rican card game Briscas.

## What is here now

- A native SwiftUI app shell.
- A playable two-player Briscas match loop.
- A simple AI opponent.
- Three starter roguelike relics that modify scoring.
- A moody visual direction inspired by stylish indie games, while keeping the rules readable for a first build.

## How to open it

1. Open `BriscasRogue.xcodeproj` in Xcode.
2. Choose an iPhone simulator.
3. Press the Run button.

## Beginner notes

- `Models` contains the game facts and rules.
- `ViewModels` contains the current match state.
- `Views` contains reusable SwiftUI screens and card components.
- `ContentView.swift` decides whether you are choosing a relic or playing at the table.

## Next milestones

- Add a full run map with several encounters.
- Add more relics and curses.
- Improve opponent AI.
- Replace symbolic cards with illustrated Spanish deck art.
- Add animation, sound, and match-end rewards.
