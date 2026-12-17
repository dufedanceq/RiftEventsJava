execute unless score @s rift.part matches 0..4 run kill @s
execute if score @s rift.part matches 0 run function rift_events:rig/display0
execute if score @s rift.part matches 1 run function rift_events:rig/display1
execute if score @s rift.part matches 2 run function rift_events:rig/display2
execute if score @s rift.part matches 3 run function rift_events:rig/display3
execute if score @s rift.part matches 4 run function rift_events:rig/display4
