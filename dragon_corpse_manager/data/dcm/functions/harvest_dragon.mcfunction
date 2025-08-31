# Visual and sound effects
execute at @e[tag=dcm_harvest,limit=1] run particle minecraft:explosion ~ ~1 ~ 1 1 1 0.1 10
execute at @e[tag=dcm_harvest,limit=1] run particle minecraft:dragon_breath ~ ~1 ~ 0.5 0.5 0.5 0.05 50
execute at @e[tag=dcm_harvest,limit=1] run playsound minecraft:entity.ender_dragon.hurt master @a[distance=..20] ~ ~ ~ 0.5 1.5

# Drop all loot based on exact table
execute as @e[tag=dcm_harvest] at @s run function dcm:drop_loot

# Remove dragon
kill @e[tag=dcm_harvest]

# Success sound
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.5 1.2