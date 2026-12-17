execute unless dimension minecraft:overworld run tellraw @s {"text":"Rifts only open in the Overworld.","color":"red"}
execute if dimension minecraft:overworld if score #active rift.sys matches 1 run tellraw @s {"text":"A rift is already open.","color":"red"}
execute if dimension minecraft:overworld if score #active rift.sys matches 0 unless entity @e[tag=rift.new] run function rift_events:spawn_near
