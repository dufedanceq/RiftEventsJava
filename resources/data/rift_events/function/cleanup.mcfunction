scoreboard players set #active rift.sys 0
scoreboard players operation #cooldown rift.sys = #interval rift.sys
bossbar set rift_events:event visible false
bossbar set rift_events:event players
kill @e[tag=rift.mob]
kill @e[tag=rift.anchor]
kill @e[tag=rift.model]
function rift_events:boss/hide
