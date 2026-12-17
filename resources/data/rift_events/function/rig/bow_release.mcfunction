scoreboard players set #bow rift.sys 61
scoreboard players operation #bow rift.sys -= @s rift.recoil
scoreboard players remove @s rift.recoil 3
execute if score @s rift.recoil matches ..0 run scoreboard players set @s rift.recoil 0
