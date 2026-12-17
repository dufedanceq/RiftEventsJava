data merge entity @s {IsBaby:0b}
tag @s add rift.mob
tag @s add rift.boss
scoreboard players operation @s rift.id = #id rift.sys
data merge entity @s {PersistenceRequired:1b,CustomNameVisible:1b,CustomName:{"text":"Void Warden","color":"dark_purple"}}
attribute @s minecraft:max_health base set 240
data modify entity @s Health set value 240f
attribute @s minecraft:movement_speed base set 0.29
attribute @s minecraft:follow_range base set 36
attribute @s minecraft:attack_damage base set 10
item replace entity @s weapon.mainhand with minecraft:iron_sword[minecraft:item_model="rift_events:invisible"]
effect give @s minecraft:invisibility infinite 0 true
effect give @s minecraft:fire_resistance infinite 0 true
function rift_events:fire/guard
scoreboard players add #uid rift.uid 1
scoreboard players operation @s rift.uid = #uid rift.uid
scoreboard players operation #spawnUid rift.uid = @s rift.uid
scoreboard players set @s rift.kind 3
attribute @s minecraft:scale base set 1.35
scoreboard players set @s rift.walk 0
execute store result score @s rift.px run data get entity @s Pos[0] 32
execute store result score @s rift.pz run data get entity @s Pos[2] 32
execute at @s summon minecraft:item_display run function rift_events:model/spawn/void_2
function rift_events:boss/show
data merge entity @s {drop_chances:{mainhand:0.0f}}
