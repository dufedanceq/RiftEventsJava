scoreboard players set #clock rift.sys 0
scoreboard players enable @a rift_status
execute as @a[scores={rift_status=1..}] at @s run function rift_events:status
scoreboard players set @a[scores={rift_status=1..}] rift_status 0
execute as @a if items entity @s weapon.offhand minecraft:amethyst_shard[minecraft:custom_data~{rift_relic:"void"}] run effect give @s minecraft:resistance 2 0 true
execute as @a if items entity @s weapon.offhand minecraft:magma_cream[minecraft:custom_data~{rift_relic:"ember"}] run effect give @s minecraft:fire_resistance 2 0 true
execute as @a if items entity @s weapon.offhand minecraft:prismarine_crystals[minecraft:custom_data~{rift_relic:"frost"}] run effect give @s minecraft:speed 2 0 true
execute as @a if items entity @s weapon.offhand minecraft:echo_shard[minecraft:custom_data~{rift_relic:"void"}] run effect give @s minecraft:resistance 2 0 true
