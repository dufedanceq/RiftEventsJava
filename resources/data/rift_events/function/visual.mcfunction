scoreboard players set #vfx rift.sys 0
scoreboard players add #phase rift.sys 1
execute if score #phase rift.sys matches 6.. run scoreboard players set #phase rift.sys 0
execute if score #type rift.sys matches 1 run function rift_events:visual/void
execute if score #type rift.sys matches 2 run function rift_events:visual/ember
execute if score #type rift.sys matches 3 run function rift_events:visual/frost
