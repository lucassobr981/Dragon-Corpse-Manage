# Check if debug mode is enabled
execute if score #debug_mode dcm_debug matches 1 run tellraw @s {"text":"=====================================================","color":"gold"}
execute if score #debug_mode dcm_debug matches 1 run tellraw @s {"text":"[DCM DEBUG] Sneak press detected!","color":"yellow","bold":true}

# Check for dead dragons nearby
execute if entity @e[type=iceandfire:fire_dragon,distance=..6,nbt={Health:0.0f}] if score #debug_mode dcm_debug matches 1 run tellraw @s {"text":"[DCM DEBUG] Found dead fire dragon nearby","color":"green"}
execute if entity @e[type=iceandfire:fire_dragon,distance=..6,nbt={Health:0.0f}] run tag @e[type=iceandfire:fire_dragon,distance=..6,nbt={Health:0.0f},limit=1,sort=nearest] add dcm_harvest

execute if entity @e[type=iceandfire:ice_dragon,distance=..6,nbt={Health:0.0f}] if score #debug_mode dcm_debug matches 1 run tellraw @s {"text":"[DCM DEBUG] Found dead ice dragon nearby","color":"green"}
execute if entity @e[type=iceandfire:ice_dragon,distance=..6,nbt={Health:0.0f}] run tag @e[type=iceandfire:ice_dragon,distance=..6,nbt={Health:0.0f},limit=1,sort=nearest] add dcm_harvest

execute if entity @e[type=iceandfire:lightning_dragon,distance=..6,nbt={Health:0.0f}] if score #debug_mode dcm_debug matches 1 run tellraw @s {"text":"[DCM DEBUG] Found dead lightning dragon nearby","color":"green"}
execute if entity @e[type=iceandfire:lightning_dragon,distance=..6,nbt={Health:0.0f}] run tag @e[type=iceandfire:lightning_dragon,distance=..6,nbt={Health:0.0f},limit=1,sort=nearest] add dcm_harvest

# Tag the triggering player for reference
tag @s add dcm_triggerer

# Use advanced stage detection
execute as @e[tag=dcm_harvest] run function dcm:detect_stage

# Gender detection
execute as @e[tag=dcm_harvest] unless score @s dcm_gender matches 0.. store result score @s dcm_gender run data get entity @s Gender
execute as @e[tag=dcm_harvest] unless score @s dcm_gender matches 0.. run scoreboard players set @s dcm_gender 0

# Show debug info for the harvested dragon (ONLY to triggering player)
execute if score #debug_mode dcm_debug matches 1 as @e[tag=dcm_harvest,tag=dcm_show_debug] run tellraw @a[tag=dcm_triggerer] [{"text":"[DCM DEBUG] Max HP detected: ","color":"green"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"}]

execute if score #debug_mode dcm_debug matches 1 as @e[tag=dcm_harvest,tag=dcm_show_debug,scores={dcm_stage=1}] run tellraw @a[tag=dcm_triggerer] [{"text":"[DCM DEBUG] Stage 1 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 0-115)","color":"gold"}]
execute if score #debug_mode dcm_debug matches 1 as @e[tag=dcm_harvest,tag=dcm_show_debug,scores={dcm_stage=2}] run tellraw @a[tag=dcm_triggerer] [{"text":"[DCM DEBUG] Stage 2 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 116-211)","color":"gold"}]
execute if score #debug_mode dcm_debug matches 1 as @e[tag=dcm_harvest,tag=dcm_show_debug,scores={dcm_stage=3}] run tellraw @a[tag=dcm_triggerer] [{"text":"[DCM DEBUG] Stage 3 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 212-307)","color":"gold"}]
execute if score #debug_mode dcm_debug matches 1 as @e[tag=dcm_harvest,tag=dcm_show_debug,scores={dcm_stage=4}] run tellraw @a[tag=dcm_triggerer] [{"text":"[DCM DEBUG] Stage 4 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 308-403)","color":"gold"}]
execute if score #debug_mode dcm_debug matches 1 as @e[tag=dcm_harvest,tag=dcm_show_debug,scores={dcm_stage=5}] run tellraw @a[tag=dcm_triggerer] [{"text":"[DCM DEBUG] Stage 5 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 404-500)","color":"gold"}]

execute if score #debug_mode dcm_debug matches 1 as @e[tag=dcm_harvest,tag=dcm_show_debug,scores={dcm_gender=0}] run tellraw @a[tag=dcm_triggerer] [{"text":"[DCM DEBUG] Gender: ","color":"cyan"},{"score":{"name":"@s","objective":"dcm_gender"},"color":"white"},{"text":" (Male)","color":"blue"}]
execute if score #debug_mode dcm_debug matches 1 as @e[tag=dcm_harvest,tag=dcm_show_debug,scores={dcm_gender=1}] run tellraw @a[tag=dcm_triggerer] [{"text":"[DCM DEBUG] Gender: ","color":"cyan"},{"score":{"name":"@s","objective":"dcm_gender"},"color":"white"},{"text":" (Female)","color":"pink"}]

# Remove debug tag
tag @e[tag=dcm_show_debug] remove dcm_show_debug

# FIXED LOGIC: Check if harvest will happen BEFORE showing messages
execute if entity @e[tag=dcm_harvest] if score #debug_mode dcm_debug matches 1 run tellraw @s {"text":"[DCM DEBUG] Proceeding to harvest dragon...","color":"green"}
execute if entity @e[tag=dcm_harvest] run function dcm:harvest_dragon

# ONLY show "no dragons" if NO harvest happened
execute unless entity @e[tag=dcm_harvest] if score #debug_mode dcm_debug matches 1 run tellraw @s {"text":"[DCM DEBUG] No dead dragons found within 6 blocks","color":"red"}

# End debug block
execute if score #debug_mode dcm_debug matches 1 run tellraw @s {"text":"=====================================================","color":"gold"}

# Clean up tags
tag @e remove dcm_harvest
tag @s remove dcm_triggerer