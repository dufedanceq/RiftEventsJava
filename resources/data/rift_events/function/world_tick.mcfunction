execute as @e[tag=rift.anchor] unless score @s rift.id = #id rift.sys run kill @s
execute as @e[tag=rift.mob] unless score @s rift.id = #id rift.sys run kill @s
execute as @e[tag=rift.model] unless score @s rift.id = #id rift.sys run kill @s
scoreboard players add #animclock rift.sys 1
execute if score #animclock rift.sys matches 1.. run scoreboard players set #animclock rift.sys 0
execute if score #active rift.sys matches 1 as @e[tag=rift.mob,type=minecraft:zombie,nbt={IsBaby:1b}] run data merge entity @s {IsBaby:0b}
execute if score #active rift.sys matches 1 as @e[tag=rift.mob,type=minecraft:husk,nbt={IsBaby:1b}] run data merge entity @s {IsBaby:0b}
execute if score #active rift.sys matches 1 as @e[tag=rift.archer] at @s as @e[type=minecraft:arrow,tag=!rift.arrow_seen,distance=..5] run function rift_events:archer/arrow
tag @e[tag=rift.model] remove rift.valid
execute if score #active rift.sys matches 1 as @e[tag=rift.mob,scores={rift.kind=1..9}] at @s run function rift_events:rig/update
kill @e[tag=rift.model,tag=!rift.valid]
execute if score #active rift.sys matches 1 as @e[tag=rift.mob] run function rift_events:fire/check
execute if score #active rift.sys matches 1 if score #clock rift.sys matches 0 as @e[tag=rift.mob,type=!minecraft:blaze] unless items entity @s armor.head minecraft:paper[minecraft:custom_data~{rift_sun_guard:1b}] run function rift_events:fire/guard
