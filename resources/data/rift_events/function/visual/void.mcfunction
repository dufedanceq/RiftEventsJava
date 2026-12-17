execute if score #phase rift.sys matches 0 run function rift_events:visual/void_0
execute if score #phase rift.sys matches 1 run function rift_events:visual/void_1
execute if score #phase rift.sys matches 2 run function rift_events:visual/void_2
execute if score #phase rift.sys matches 3 run function rift_events:visual/void_3
execute if score #phase rift.sys matches 4 run function rift_events:visual/void_4
execute if score #phase rift.sys matches 5 run function rift_events:visual/void_5
particle minecraft:portal ~0.000 ~1.500 ~0.000 0.40 0.65 0.17 .035 12 normal @a[distance=..64]
particle minecraft:reverse_portal ~0.000 ~1.500 ~0.000 0.52 0.72 0.20 .055 8 normal @a[distance=..64]
particle minecraft:reverse_portal ~0.000 ~0.180 ~0.000 0.75 0.10 0.75 .025 4 normal @a[distance=..64]
