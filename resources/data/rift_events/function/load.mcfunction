scoreboard objectives add rift.sys dummy
scoreboard objectives add rift.id dummy
scoreboard objectives add rift_status trigger
execute unless score #active rift.sys matches 0..1 run scoreboard players set #active rift.sys 0
execute unless score #interval rift.sys matches 200.. run scoreboard players set #interval rift.sys 12000
execute unless score #cooldown rift.sys matches 0.. run scoreboard players set #cooldown rift.sys 4800
execute unless score #id rift.sys matches 0.. run scoreboard players set #id rift.sys 0
scoreboard players set #clock rift.sys 0
bossbar add rift_events:event {"text":"Rift","color":"light_purple"}
bossbar set rift_events:event visible false
bossbar set rift_events:event players
execute if score #active rift.sys matches 1 run bossbar set rift_events:event visible true
scoreboard objectives add rift.uid dummy
scoreboard objectives add rift.kind dummy
execute unless score #uid rift.uid matches 0.. run scoreboard players set #uid rift.uid 0
scoreboard players set #vfx rift.sys 0
scoreboard players set #phase rift.sys 0
scoreboard objectives add rift.walk dummy
scoreboard objectives add rift.px dummy
scoreboard objectives add rift.pz dummy
scoreboard objectives add rift.pose dummy
scoreboard players set #animclock rift.sys 0
bossbar add rift_events:boss_health {"text":"Rift Guardian","color":"red"}
bossbar set rift_events:boss_health visible false
bossbar set rift_events:boss_health players
scoreboard objectives add rift.draw dummy
scoreboard objectives add rift.recoil dummy
scoreboard objectives add rift.movehold dummy
scoreboard objectives add rift.part dummy
scoreboard objectives add rift.attack dummy
function rift_events:rig/keys
