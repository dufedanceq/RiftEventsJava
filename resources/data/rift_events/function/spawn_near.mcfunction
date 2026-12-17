summon minecraft:marker ~ ~ ~ {Tags:["rift.anchor","rift.new"]}
execute store success score #placed rift.sys run spreadplayers ~28 ~28 0 16 false @e[tag=rift.new,sort=nearest,limit=1]
execute if score #placed rift.sys matches 0 run kill @e[tag=rift.new]
execute if score #placed rift.sys matches 0 run scoreboard players set #cooldown rift.sys 200
