# ChallengeStakes

A Balatro mod that lets you play any challenge on any stake. Want Golden Needle on Black Stake? Pick the challenge, set the stake, press Play.

In the base game every challenge starts on White Stake. This mod adds a stake selector above the Play button on the challenge screen, and the run starts with every modifier from that stake and the ones below it.

## Requirements

- [Lovely](https://github.com/ethangreen-dev/lovely-injector)
- [Steamodded](https://github.com/Steamodded/smods) is recommended. The mod was built against Steamodded 1.0.0 and should also load without it, though that setup hasn't been tested. With Steamodded, modded stakes show up in the selector too.

## Install

1. Download this repository (Code > Download ZIP) and extract it.
2. Move the extracted folder into `%AppData%\Balatro\Mods`. The folder name doesn't matter, but `lovely.toml` has to sit directly inside it, as in `Mods\ChallengeStakes\lovely.toml`.
3. Start the game.

## Using it

Open Challenges, pick one, and use the Stake arrows above Play. Your choice is saved to your profile and kept apart from the stake you use for normal runs.

All stakes can be selected, including ones you haven't unlocked on any deck yet.

## How stakes and challenge rules combine

The game applies stake modifiers before challenge rules, and a challenge rule like "6 discards" sets the value outright. Left alone, that would wipe out Blue Stake's -1 discard. The mod records how the stake changed your starting hands, discards, hand size and so on, then applies the same change on top of the challenge's numbers. Golden Needle on Blue Stake or higher gives you 5 discards instead of 6. Values never go below 0.

Everything else (no Small Blind reward, faster ante scaling, Eternal, Perishable and Rental jokers in the shop) applies as it would on a normal run.

## Wins

A challenge win still only marks the challenge as completed. The game doesn't record deck or stake wins for challenge runs, so you won't get stake stickers from them, and the mod doesn't track which stake you beat a challenge on.

## What it patches

`lovely.toml` makes four pattern patches and appends `challenge_stakes.lua` to `main.lua`:

- `functions/button_callbacks.lua`: `G.FUNCS.start_challenge_run` uses the selected stake instead of `stake = 1`.
- `functions/UI_definitions.lua`: adds the stake selector above the challenge Play button.
- `game.lua`: records the stake's changes to the starting params just before the deck is applied.
- `game.lua`: challenge `rules.modifiers` values get that change added back.

If something doesn't work, check `Mods/lovely/log` for a patch that failed to apply.

## License

MIT. See [LICENSE](LICENSE). Fork it, fix it, put it in your modpack.
