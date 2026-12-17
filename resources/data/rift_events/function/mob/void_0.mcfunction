data merge entity @s {IsBaby:0b}
tag @s add rift.mob
scoreboard players operation @s rift.id = #id rift.sys
data merge entity @s {PersistenceRequired:1b,CustomNameVisible:1b,CustomName:{"text":"Void Sentinel","color":"dark_purple"}}
attribute @s minecraft:max_health base set 30
data modify entity @s Health set value 30f
attribute @s minecraft:movement_speed base set 0.27
attribute @s minecraft:follow_range base set 36
attribute @s minecraft:attack_damage base set 5
effect give @s minecraft:invisibility infinite 0 true
effect give @s minecraft:fire_resistance infinite 0 true
function rift_events:fire/guard
scoreboard players add #uid rift.uid 1
scoreboard players operation @s rift.uid = #uid rift.uid
scoreboard players operation #spawnUid rift.uid = @s rift.uid
scoreboard players set @s rift.kind 1
scoreboard players set @s rift.walk 0
execute store result score @s rift.px run data get entity @s Pos[0] 32
execute store result score @s rift.pz run data get entity @s Pos[2] 32
execute at @s summon minecraft:item_display run function rift_events:model/spawn/void_0
