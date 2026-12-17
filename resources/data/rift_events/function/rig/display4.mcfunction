execute if score #seen4 rift.sys matches 1 run return run kill @s
scoreboard players set #seen4 rift.sys 1
tag @s add rift.valid
tp @s ~ ~ ~ ~180 0
execute if score #kind rift.sys matches 5 run function rift_events:rig/orbit4 with storage rift_events:rig pose
execute unless score #kind rift.sys matches 5 unless score #isarcher rift.sys matches 1 run function rift_events:rig/rotate4 with storage rift_events:rig pose
