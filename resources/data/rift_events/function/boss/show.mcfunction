execute store result score #bhmax rift.sys run attribute @s minecraft:max_health get 10
execute store result bossbar rift_events:boss_health max run scoreboard players get #bhmax rift.sys
bossbar set rift_events:boss_health style progress
function rift_events:boss/update
