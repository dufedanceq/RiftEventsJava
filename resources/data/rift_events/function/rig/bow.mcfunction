execute unless score @s rift.draw matches 0..45 run scoreboard players set @s rift.draw 0
execute unless score @s rift.recoil matches 0..15 run scoreboard players set @s rift.recoil 0
scoreboard players set #release rift.sys 0
execute if score @s rift.recoil matches 1.. run scoreboard players set #release rift.sys 1
execute if score #release rift.sys matches 1 run function rift_events:rig/bow_release
execute if score #release rift.sys matches 0 if score #aim rift.sys matches 1 if score @s rift.draw matches ..43 run scoreboard players add @s rift.draw 2
execute if score #release rift.sys matches 0 if score #aim rift.sys matches 1 if score @s rift.draw matches 44.. run scoreboard players set @s rift.draw 45
execute if score #release rift.sys matches 0 if score #aim rift.sys matches 0 if score @s rift.draw matches 2.. run scoreboard players remove @s rift.draw 2
execute if score #release rift.sys matches 0 if score #aim rift.sys matches 0 if score @s rift.draw matches 1 run scoreboard players set @s rift.draw 0
execute if score #release rift.sys matches 0 run scoreboard players operation #bow rift.sys = @s rift.draw
