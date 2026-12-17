scoreboard players operation #target rift.uid = @s rift.uid
scoreboard players operation #spawnUid rift.uid = @s rift.uid
scoreboard players operation #kind rift.sys = @s rift.kind
scoreboard players set #isarcher rift.sys 0
execute if entity @s[tag=rift.archer] run scoreboard players set #isarcher rift.sys 1
execute store result score #nowX rift.sys run data get entity @s Pos[0] 32
execute store result score #nowZ rift.sys run data get entity @s Pos[2] 32
scoreboard players set #moving rift.sys 0
execute unless score @s rift.px = #nowX rift.sys run scoreboard players set #moving rift.sys 1
execute unless score @s rift.pz = #nowZ rift.sys run scoreboard players set #moving rift.sys 1
scoreboard players operation @s rift.px = #nowX rift.sys
scoreboard players operation @s rift.pz = #nowZ rift.sys
execute unless score @s rift.movehold matches 0..4 run scoreboard players set @s rift.movehold 0
execute if score #moving rift.sys matches 1 run scoreboard players set @s rift.movehold 4
execute if score #moving rift.sys matches 0 if score @s rift.movehold matches 1.. run scoreboard players remove @s rift.movehold 1
execute if score @s rift.movehold matches 1.. run scoreboard players set #moving rift.sys 1
execute unless score @s rift.walk matches 0..59 run scoreboard players set @s rift.walk 0
execute if score #moving rift.sys matches 1 run scoreboard players add @s rift.walk 3
execute if score #kind rift.sys matches 5 if score #moving rift.sys matches 0 run scoreboard players add @s rift.walk 3
execute if score @s rift.walk matches 60.. run scoreboard players remove @s rift.walk 60
execute if score #moving rift.sys matches 0 unless score #kind rift.sys matches 5 run scoreboard players set @s rift.walk 0
scoreboard players operation #frame rift.sys = @s rift.walk
scoreboard players set #aim rift.sys 0
execute on target if entity @s[distance=..20] run scoreboard players set #aim rift.sys 1
scoreboard players set #melee rift.sys 0
execute unless score #isarcher rift.sys matches 1 unless score #kind rift.sys matches 5 on target if entity @s[distance=..3.5] run scoreboard players set #melee rift.sys 1
execute unless score @s rift.attack matches 0..59 run scoreboard players set @s rift.attack 0
execute if score #melee rift.sys matches 1 run scoreboard players add @s rift.attack 3
execute if score @s rift.attack matches 60.. run scoreboard players remove @s rift.attack 60
execute if score #melee rift.sys matches 0 run scoreboard players set @s rift.attack 0
execute if score #melee rift.sys matches 1 run scoreboard players operation #frame rift.sys = @s rift.attack
execute store result storage rift_events:rig args.frame int 1 run scoreboard players get #frame rift.sys
execute if score #kind rift.sys matches 5 run function rift_events:rig/select_orbit with storage rift_events:rig args
execute unless score #kind rift.sys matches 5 if score #melee rift.sys matches 1 run function rift_events:rig/select_attack with storage rift_events:rig args
execute unless score #kind rift.sys matches 5 unless score #melee rift.sys matches 1 run function rift_events:rig/select_walk with storage rift_events:rig args
scoreboard players set #bow rift.sys 0
execute if score #isarcher rift.sys matches 1 run function rift_events:rig/bow
scoreboard players set #seen0 rift.sys 0
scoreboard players set #seen1 rift.sys 0
scoreboard players set #seen2 rift.sys 0
scoreboard players set #seen3 rift.sys 0
scoreboard players set #seen4 rift.sys 0
scoreboard players set #facing rift.sys 0
execute if score #isarcher rift.sys matches 1 on target if entity @s[distance=..20] facing entity @s feet run function rift_events:rig/face
execute if score #facing rift.sys matches 0 run function rift_events:rig/render
execute if score #kind rift.sys matches 1 run function rift_events:rig/repair/void_0
execute if score #kind rift.sys matches 2 run function rift_events:rig/repair/void_1
execute if score #kind rift.sys matches 3 run function rift_events:rig/repair/void_2
execute if score #kind rift.sys matches 4 run function rift_events:rig/repair/ember_0
execute if score #kind rift.sys matches 5 run function rift_events:rig/repair/ember_1
execute if score #kind rift.sys matches 6 run function rift_events:rig/repair/ember_2
execute if score #kind rift.sys matches 7 run function rift_events:rig/repair/frost_0
execute if score #kind rift.sys matches 8 run function rift_events:rig/repair/frost_1
execute if score #kind rift.sys matches 9 run function rift_events:rig/repair/frost_2
