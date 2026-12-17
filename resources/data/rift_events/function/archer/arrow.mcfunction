scoreboard players set #shot rift.sys 0
execute on origin if entity @s[tag=rift.archer] run function rift_events:archer/shot
execute if score #shot rift.sys matches 1 run tag @s add rift.arrow_seen
