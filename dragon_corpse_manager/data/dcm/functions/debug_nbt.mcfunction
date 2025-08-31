# Manual debug command - always shows info
tellraw @s {"text":"=====================================================","color":"gold"}
tellraw @s {"text":"[DCM] MANUAL NBT DEBUG","color":"gold","bold":true}

# Check if any dragons exist nearby
execute if entity @e[type=iceandfire:fire_dragon,distance=..20] run tellraw @s {"text":"Fire dragons found nearby","color":"green"}
execute if entity @e[type=iceandfire:ice_dragon,distance=..20] run tellraw @s {"text":"Ice dragons found nearby","color":"blue"}
execute if entity @e[type=iceandfire:lightning_dragon,distance=..20] run tellraw @s {"text":"Lightning dragons found nearby","color":"yellow"}

execute unless entity @e[type=iceandfire:fire_dragon,distance=..20] unless entity @e[type=iceandfire:ice_dragon,distance=..20] unless entity @e[type=iceandfire:lightning_dragon,distance=..20] run tellraw @s {"text":"No dragons found within 20 blocks","color":"red"}

# Show basic info about nearest dragon
execute as @e[type=iceandfire:fire_dragon,distance=..20,limit=1,sort=nearest] run tellraw @a [{"text":"Nearest Fire Dragon - Health: ","color":"red"},{"nbt":"Health","entity":"@s","color":"white"}]
execute as @e[type=iceandfire:ice_dragon,distance=..20,limit=1,sort=nearest] run tellraw @a [{"text":"Nearest Ice Dragon - Health: ","color":"blue"},{"nbt":"Health","entity":"@s","color":"white"}]
execute as @e[type=iceandfire:lightning_dragon,distance=..20,limit=1,sort=nearest] run tellraw @a [{"text":"Nearest Lightning Dragon - Health: ","color":"yellow"},{"nbt":"Health","entity":"@s","color":"white"}]

# Try to show stage-related NBT
execute as @e[type=iceandfire:fire_dragon,distance=..20,limit=1,sort=nearest] run tellraw @a [{"text":"DragonStage: ","color":"gray"},{"nbt":"DragonStage","entity":"@s","color":"white"}]
execute as @e[type=iceandfire:fire_dragon,distance=..20,limit=1,sort=nearest] run tellraw @a [{"text":"Gender: ","color":"gray"},{"nbt":"Gender","entity":"@s","color":"white"}]

tellraw @s {"text":"=====================================================","color":"gold"}