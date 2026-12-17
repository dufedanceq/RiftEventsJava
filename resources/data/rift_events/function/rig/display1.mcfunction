execute if score #seen1 rift.sys matches 1 run return run kill @s
scoreboard players set #seen1 rift.sys 1
tag @s add rift.valid
tp @s ~ ~ ~ ~180 0
execute if score #kind rift.sys matches 5 run function rift_events:rig/orbit1 with storage rift_events:rig pose
execute unless score #kind rift.sys matches 5 unless score #isarcher rift.sys matches 1 run function rift_events:rig/rotate1 with storage rift_events:rig pose
execute if score #isarcher rift.sys matches 1 run function rift_events:rig/rotate1 with storage rift_events:rig pose
