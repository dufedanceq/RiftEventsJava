RIFT EVENTS 1.6.0 JAVA EDITION | Minecraft Java 26.2 / Fabric

Install Fabric Loader 0.19.3+ and Fabric API for 26.2. Put the JAR in mods.
Remove older Rift Events JARs first. If an old rift is open, run
/function rift_events:cancel before upgrading. Back up your world.

Both server and clients should have the mod to see the custom enemy/relic models.
The mod uses original 3D cuboid models with frame-based joint animation,
following vanilla AI and hitboxes. Archers use their own animated 3D bows, while melee swords are vanilla weapons.
Models use depth-separated surfaces, one-sided faces and corrected facing; duplicate visual entities are removed.
Walking uses 20 frames per cycle and is updated at the game tick rate.
Archers raise, draw and release their bows with intermediate frames.
Undead wear invisible sun guards; all rift enemies have their fire ticks cleared.
Archers aim at their AI target and react to the real arrow projectile on release.
Rift zombies and husks are always adults. Cinder Wisps have rotating rods.
Boss HP: Void Warden 240, Inferno Colossus 300, Glacial Sovereign 260.
The boss health bar shows live remaining HP and disappears when the boss dies.
All gameplay text is English. The Void Prism replaces the Void Shard.

Three rift types, three waves each, and nine unique enemy appearances.
The first rift opens after about four minutes of Overworld survival play.
Approach within 28 blocks, clear all waves in six minutes, and receive a relic.
Hold a relic in your offhand: Void Prism (Resistance I), Ember Heart (Fire
Resistance), or Frost Core (Speed I). Older relics still work.

/trigger rift_status - show the active rift or countdown (no operator required).
/function rift_events:start - spawn a random rift nearby (operator, Overworld).
/function rift_events:cancel - cancel the active rift (operator).
/scoreboard players set #interval rift.sys 6000 - 5-minute interval (operator).

One event at a time, Overworld only; Normal difficulty recommended.
Only install one version of Rift Events at a time.

1.5: articulated body parts with client-interpolated rotations; 60 keyframes
for walking, melee attack, wisp orbit and bow animation. The server samples
keyframes at its normal tick rate; smooth transforms interpolate on the client.
Rift models glow in the portal color, with light-emitting 3D accents.

JAVA EDITION: The Fabric server-tick callback controls the event lifecycle. Resource functions implement model creation, animation, particles, item definitions and compatibility commands.
