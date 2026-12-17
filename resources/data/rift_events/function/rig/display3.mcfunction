execute if score #seen3 rift.sys matches 1 run return run kill @s
scoreboard players set #seen3 rift.sys 1
tag @s add rift.valid
tp @s ~ ~ ~ ~180 0
execute if score #kind rift.sys matches 5 run function rift_events:rig/orbit3 with storage rift_events:rig pose
execute unless score #kind rift.sys matches 5 unless score #isarcher rift.sys matches 1 run function rift_events:rig/rotate3 with storage rift_events:rig pose
execute if score #isarcher rift.sys matches 1 unless score @s rift.pose = #bow rift.sys run function rift_events:rig/bow_display
