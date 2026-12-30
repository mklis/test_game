# Star Garden playtest

Can a player find three stars and navigate the hedges without a tutorial? The prototype uses a fixed 960 × 540 garden, keyboard movement and instant restart. Art is temporary.

- Start at 0/3. Walk into a hedge and the outer boundary. Both should block movement.
- Collect the upper-left star, then the center star. Crossing an empty pickup location should leave the count unchanged.
- Pass above the right hedge and turn south to reach the last star. Expect 3/3 and a victory message.
- Hold Shift while moving, then release it. Expect faster movement followed by normal walking speed.
- Compare the victory time with the clock. Both should stay fixed after the last pickup.
- Press R after victory or during play. Expect the starting position, three stars, 0/3 and a fresh timer.
- Check the version in the bottom-right corner during play and on both end screens. Winning adds stars and confetti.
- Walk right to the vertical lane just beyond the center star and wait for the minotaur. Contact ends the game and freezes the clock. Press R to restore the patrol and start over.

Godot 4.8 automated runs reached victory and reset successfully. The right hedge blocks a straight approach from the middle star. Watch whether first-time players spot the gap above it.
