execute store result storage rift_events:rig args.frame int 1 run scoreboard players get #bow rift.sys
execute if score #kind rift.sys matches 7 run data modify storage rift_events:rig args.name set value "frost/frost_archer"
execute if score #kind rift.sys matches 9 run data modify storage rift_events:rig args.name set value "frost/glacial_sovereign"
execute if score #kind rift.sys matches 2 run data modify storage rift_events:rig args.name set value "void/void_revenant"
execute if score #bow rift.sys matches 0 run function rift_events:rig/bow_idle with storage rift_events:rig args
execute if score #bow rift.sys matches 1..60 run function rift_events:rig/bow_frame with storage rift_events:rig args
scoreboard players operation @s rift.pose = #bow rift.sys
