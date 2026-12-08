# There Is No Enemy

*There Is No Enemy* is a 2D side-scrolling narrative game about a war veteran living with PTSD. You play as the veteran, and memories of the battlefield keep breaking into an ordinary day: a city street gives way to sandbags and barbed wire, then returns. The game asks the player to feel how that disrupts normal life.

Made by Unvalanche, a team of seven, in GameMaker (GML) at the University of Utah in Fall 2026, completed within three months.

## Play

- Download on itch.io: [chankim.itch.io/there-is-no-enemy](https://chankim.itch.io/there-is-no-enemy)
- Or get the build from [GitHub Releases](https://github.com/Unvalanche/ThereIsNoEnemy/releases)

## Demo

[![Watch the demo on YouTube](https://img.youtube.com/vi/y84bO2T1uCI/hqdefault.jpg)](https://www.youtube.com/watch?v=y84bO2T1uCI)

## Screenshots

| | |
|---|---|
| ![Opening line](docs/media/screenshot-1.png) | ![Waking up on the battlefield](docs/media/screenshot-2.png) |
| ![Pushing a crate](docs/media/screenshot-3.png) | ![Finding a fallen soldier](docs/media/screenshot-4.png) |

## What's in the game

- The player switches between the present-day street and the battlefield at flashback points, each with its own music and transition sound.
- Platforming with pushable and pullable crates, tripwires, gunfire zones, spikes and water, plus checkpoints that restore the level state when the player dies.
- Branching dialogue written in [Chatterbox](https://github.com/JujuAdams/Chatterbox) story files (`datafiles/storyfiles/*.chatter`). Writers trigger game events from the script itself, such as dropping a bomb, taking control from the player, knocking the player back or fading to another room, through custom commands registered in `scripts/scr_chatterbox_commands`.
- Speech bubbles with typed text rendered by [Scribble](https://github.com/JujuAdams/Scribble).
- Inspectable objects (letters, medals, pill bottles) that open a close-up view.

## Controls

| Action | Keys |
|---|---|
| Move | A / D or ← / → |
| Jump | Space, W or ↑ |
| Run | Shift |
| Push, pull, inspect | J |
| Advance dialogue | Enter |
| Choose a dialogue option | W / S or 1, 2, 3, then Enter |
| Restart after death | R |

## Team

| Role | Name |
|---|---|
| Producer | Alex Wei |
| Engineer | Larry Jiale Wang |
| Engineer | Kunzhan Wu |
| Artist | Botian Xing |
| Artist | Andrii Chuklin |
| Designer | Chan Kim |
| Designer | Sean |

## Building

Open `ThereIsNoEnemy.yyp` in [GameMaker](https://gamemaker.io/) IDE version 2026.0.0.16.

## License

- **Code** (`scripts/`, `objects/`, `rooms/`, `shaders/` and other GML/project files): [MIT](LICENSE).
- **Art, audio, story and dialogue** (`sprites/`, `tilesets/`, `sounds/`, `datafiles/storyfiles/`): All Rights Reserved, see [LICENSE-ASSETS.md](LICENSE-ASSETS.md).
- **Third-party code and fonts** keep their own licenses: see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
