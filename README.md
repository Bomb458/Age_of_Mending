# Possible Minetest Blockgame

## WARNING
This game is **in development**; expect **sporadic**, game-breaking, **world corrupting** updates to happen **indesciminately and at random**. Assume that updating to the next version will **corrupt all worlds irreversably**.
You have been warned.

### Compatible with mte 5.6+. Other versions unknown. Definitely doesn't work on 4.x
Always using the newest version, assume no backwards compat.

## What is the game's scope?
It is a sandbox, mechanic-centred world building game. The style or setting is early gunpowder era with low fantasy elements (think LoTR level magic at most). The focus is on the player building, exploring and defending their own home and world. World building and creating a place for yourself is what it should be best at.

## What about the name?
idk.




# Contributing
Assume adding content is closed for the general public: Approval for PRs is extremely strict in game design and direction requirements, in licensing and in code structure. That said, more ideas is good, and if you have ideas that fit the design principles below, talk about it on the discord or open an issue (make sure someone hasn't made one about the same thing before).

## LICENSES and copyleft
If a commit contains copyleft licensed material, or any licensed material that would require use to re-license this entire project under someone else's copyright, that commit will be reverted. Developers of the project should be able to fork at any point without legal problems and use the code for any purpose.

No licenses with restrictions on use; no CC-BY-SA-NC for example.

Free and open source. Free as in freedom, not free as in "free but you do as we tell you".




# Design Information and Guide

## The project scope

A game that:
- is a blockgame
- fun to play
- allows creativity
- allow many different play styles
- have optional challenges
- have resources that are obtained through varied methods

## Main Design Principles
### Sandbox
  - every part of the game should be at least mostly optional, have multiple ways to achieve the same thing, no arbitrary goals set by the devs
### Fun
  - design and mechanics should encourage behaviors in the player that are fun
  - don’t add things that encourage the player to do boring tasks or that encourage the game to be exploited in a boring way
  - exploiting the game in fun, fair ways = good
### Emergent
  - features should interact due to being independent and generalized instead of specific (content vs mechanics)
  - adding something that has interactions with two other things means we get very rich gameplay possibilities just from adding one thing, because those two things each interact with two other things and so on
### Fair
  - there should be an obvious cause > effect, rather than random inconveniences
  - don't punish the player
### Abstracted
  - over-simulation should probably be avoided unless *absolutely necessary* for the mechanic to work (i.e. redstone is simulated, but we don’t need to simulate air pressure so we know if the player is hot and needs to drink more water - that would be oversimulated)
  - arguably, having to drink water is also oversimulated
  - ask "does this make gameplay more interesting" and not from a developer standpoint but from a player's


## More Design Principles

1. features should be general features and interact with other features
  - instead of adding an arrow shooter node, add dispensers which can shoot anything that’s a projectile
  - to prevent you from shooting all projectiles, allow the projectile definition to choose whether it can be shot
2. specific mechanics that only have one use can be made a branching feature
  - if we have slimes in the game and they give slime balls, we add slime blocks which interact with other parts of the game (e.g. redstone)
3. the player should not be encouraged by the game to play in a boring or monotonous way
4. the player should not be forced to play in a varied way
5. mechanics that require the player to complete more tasks should be interrogated
  - this should not be arbitrary, it should interact with other parts of the game and for a reason
  - example, don't add crafting recipes just to slow the player down on the way to crafting something cool, instead, make the items needed be interactive within the game
6. the player should not be punished by the game for wanting to do something
  - obstacles are fine, but just "making things harder" for no reason adds nothing
