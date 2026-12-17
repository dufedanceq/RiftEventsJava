execute if score #active rift.sys matches 1 run tellraw @s [{"text":"Rift open. X: ","color":"light_purple"},{"score":{"name":"#x","objective":"rift.sys"}},{"text":" Z: "},{"score":{"name":"#z","objective":"rift.sys"}},{"text":" | Wave "},{"score":{"name":"#wave","objective":"rift.sys"}},{"text":"/3"}]
scoreboard players operation #seconds rift.sys = #cooldown rift.sys
scoreboard players set #20 rift.sys 20
scoreboard players operation #seconds rift.sys /= #20 rift.sys
execute if score #active rift.sys matches 0 run tellraw @s [{"text":"Next rift in about ","color":"gray"},{"score":{"name":"#seconds","objective":"rift.sys"}},{"text":" seconds of active play."}]
