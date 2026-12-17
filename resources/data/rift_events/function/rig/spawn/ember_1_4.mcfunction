tag @s add rift.model
tag @s add rift.valid
scoreboard players operation @s rift.id = #id rift.sys
scoreboard players operation @s rift.uid = #spawnUid rift.uid
scoreboard players set @s rift.part 4
scoreboard players set @s rift.kind 5
scoreboard players set @s rift.pose -1
data merge entity @s {Glowing:1b,glow_color_override:16741663,billboard:"fixed",item_display:"none",teleport_duration:1,interpolation_duration:1,view_range:2.5f,width:5.0f,height:5.0f,transformation:{translation:[-0.500156f,0.670313f,-0.314531f],scale:[1.65f,1.65f,1.65f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"rift_events:rig/ember/cinder_wisp/orbital_rod_4"}}}
