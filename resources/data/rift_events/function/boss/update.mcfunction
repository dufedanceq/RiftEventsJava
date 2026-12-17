execute store result score #bhp rift.sys run data get entity @s Health 10
execute store result bossbar rift_events:boss_health value run scoreboard players get #bhp rift.sys
execute store result score #hpint rift.sys run data get entity @s Health 1
execute if score #bhp rift.sys matches 1.. if score #hpint rift.sys matches 0 run scoreboard players set #hpint rift.sys 1
execute store result score #hpmax rift.sys run attribute @s minecraft:max_health get 1
execute store result bossbar rift_events:boss_health max run attribute @s minecraft:max_health get 10
bossbar set rift_events:boss_health players @a[distance=..64,gamemode=!spectator]
bossbar set rift_events:boss_health visible true
execute if score @s rift.kind matches 3 run bossbar set rift_events:boss_health color purple
execute if score @s rift.kind matches 3 run bossbar set rift_events:boss_health name [{"text":"Void Warden  |  ","bold":true,"color":"white"},{"score":{"name":"#hpint","objective":"rift.sys"}},{"text":" / "},{"score":{"name":"#hpmax","objective":"rift.sys"}},{"text":" HP"}]
execute if score @s rift.kind matches 6 run bossbar set rift_events:boss_health color red
execute if score @s rift.kind matches 6 run bossbar set rift_events:boss_health name [{"text":"Inferno Colossus  |  ","bold":true,"color":"white"},{"score":{"name":"#hpint","objective":"rift.sys"}},{"text":" / "},{"score":{"name":"#hpmax","objective":"rift.sys"}},{"text":" HP"}]
execute if score @s rift.kind matches 9 run bossbar set rift_events:boss_health color blue
execute if score @s rift.kind matches 9 run bossbar set rift_events:boss_health name [{"text":"Glacial Sovereign  |  ","bold":true,"color":"white"},{"score":{"name":"#hpint","objective":"rift.sys"}},{"text":" / "},{"score":{"name":"#hpmax","objective":"rift.sys"}},{"text":" HP"}]
