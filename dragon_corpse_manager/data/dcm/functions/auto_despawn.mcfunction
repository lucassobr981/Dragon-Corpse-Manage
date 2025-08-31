# Drop all loot based on exact table
execute as @s at @s run function dcm:drop_loot

# Subtle effects
particle minecraft:soul ~ ~1 ~ 1 1 1 0.05 30
playsound minecraft:block.soul_sand.break master @a[distance=..15] ~ ~ ~ 0.3 0.5

# Remove dragon
kill @s