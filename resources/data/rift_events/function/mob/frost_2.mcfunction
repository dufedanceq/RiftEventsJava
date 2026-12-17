tag @s add rift.mob
tag @s add rift.boss
scoreboard players operation @s rift.id = #id rift.sys
data merge entity @s {PersistenceRequired:1b,CustomNameVisible:1b,CustomName:{"text":"Glacial Sovereign","color":"aqua"}}
attribute @s minecraft:max_health base set 260
data modify entity @s Health set value 260f
attribute @s minecraft:movement_speed base set 0.28
attribute @s minecraft:follow_range base set 36
item replace entity @s weapon.mainhand with minecraft:bow[minecraft:item_model="rift_events:invisible"]
effect give @s minecraft:invisibility infinite 0 true
effect give @s minecraft:fire_resistance infinite 0 true
function rift_events:fire/guard
data merge entity @s {drop_chances:{head:0.0f,mainhand:0.0f}}
tag @s add rift.archer
scoreboard players set @s rift.draw 0
scoreboard players set @s rift.recoil 0
scoreboard players add #uid rift.uid 1
scoreboard players operation @s rift.uid = #uid rift.uid
scoreboard players operation #spawnUid rift.uid = @s rift.uid
scoreboard players set @s rift.kind 9
attribute @s minecraft:scale base set 1.35
scoreboard players set @s rift.walk 0
execute store result score @s rift.px run data get entity @s Pos[0] 32
execute store result score @s rift.pz run data get entity @s Pos[2] 32
execute at @s summon minecraft:item_display run function rift_events:model/spawn/frost_2
function rift_events:boss/show
