execute store result score #fire rift.sys run data get entity @s Fire 1
execute if score #fire rift.sys matches 1.. run data merge entity @s {Fire:-20s,HasVisualFire:0b}
