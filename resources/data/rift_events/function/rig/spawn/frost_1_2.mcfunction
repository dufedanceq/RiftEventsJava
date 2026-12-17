tag @s add rift.model
tag @s add rift.valid
scoreboard players operation @s rift.id = #id rift.sys
scoreboard players operation @s rift.uid = #spawnUid rift.uid
scoreboard players set @s rift.part 2
scoreboard players set @s rift.kind 8
scoreboard players set @s rift.pose -1
data merge entity @s {Glowing:1b,glow_color_override:6086655,billboard:"fixed",item_display:"none",teleport_duration:1,interpolation_duration:1,view_range:2.5f,width:5.0f,height:5.0f,transformation:{translation:[-0.20625f,0.752812f,-0.0f],scale:[1.65f,1.65f,1.65f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rift_events:rig/frost/frozen_sentinel/right_leg"}}}
