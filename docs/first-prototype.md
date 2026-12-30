# Star Garden playtest

Can a player find three stars and navigate the hedges without a tutorial? The prototype uses a fixed 960 × 540 garden, keyboard movement and instant restart. Art is temporary.

- Start at 0/3. Walk into a hedge and the outer boundary. Both should block movement.
- Collect the upper-left star, then the center star. Crossing an empty pickup location should leave the count unchanged.
- Pass above the right hedge and turn south to reach the last star. Expect 3/3 and a victory message.
- Press R after victory or during play. Expect the starting position, three stars and 0/3.

Godot 4.8 automated runs reached victory and reset successfully. The right hedge blocks a straight approach from the middle star. Watch whether first-time players spot the gap above it.
