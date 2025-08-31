# Show debug header only if debug mode is on
execute if score #debug_mode dcm_debug matches 1 run tellraw @a {"text":"[DCM DEBUG] Starting stage detection...","color":"yellow"}

# Get max health attribute
execute store result score @s dcm_random run data get entity @s Attributes[{Name:"minecraft:generic.max_health"}].Base

# Show the HP found (only in debug mode)
execute if score #debug_mode dcm_debug matches 1 run tellraw @a [{"text":"[DCM DEBUG] Max HP detected: ","color":"green"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"}]

# Reset stage first
scoreboard players set @s dcm_stage 0

# Exact ranges as provided - NO FALLBACK
execute as @s if score @s dcm_random matches 0..115 run scoreboard players set @s dcm_stage 1
execute as @s if score @s dcm_random matches 116..211 run scoreboard players set @s dcm_stage 2
execute as @s if score @s dcm_random matches 212..307 run scoreboard players set @s dcm_stage 3
execute as @s if score @s dcm_random matches 308..403 run scoreboard players set @s dcm_stage 4
execute as @s if score @s dcm_random matches 404..500 run scoreboard players set @s dcm_stage 5

# Show final detected stage with HP range (only in debug mode)
execute if score #debug_mode dcm_debug matches 1 if score @s dcm_stage matches 1 run tellraw @a [{"text":"[DCM DEBUG] Stage 1 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 0-115)","color":"gold"}]
execute if score #debug_mode dcm_debug matches 1 if score @s dcm_stage matches 2 run tellraw @a [{"text":"[DCM DEBUG] Stage 2 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 116-211)","color":"gold"}]
execute if score #debug_mode dcm_debug matches 1 if score @s dcm_stage matches 3 run tellraw @a [{"text":"[DCM DEBUG] Stage 3 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 212-307)","color":"gold"}]
execute if score #debug_mode dcm_debug matches 1 if score @s dcm_stage matches 4 run tellraw @a [{"text":"[DCM DEBUG] Stage 4 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 308-403)","color":"gold"}]
execute if score #debug_mode dcm_debug matches 1 if score @s dcm_stage matches 5 run tellraw @a [{"text":"[DCM DEBUG] Stage 5 detected (HP: ","color":"gold"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"},{"text":" - Range: 404-500)","color":"gold"}]

# Show gender with detailed description (only in debug mode)
execute if score #debug_mode dcm_debug matches 1 if score @s dcm_gender matches 0 run tellraw @a [{"text":"[DCM DEBUG] Gender: ","color":"cyan"},{"score":{"name":"@s","objective":"dcm_gender"},"color":"white"},{"text":" (Male)","color":"blue"}]
execute if score #debug_mode dcm_debug matches 1 if score @s dcm_gender matches 1 run tellraw @a [{"text":"[DCM DEBUG] Gender: ","color":"cyan"},{"score":{"name":"@s","objective":"dcm_gender"},"color":"white"},{"text":" (Female)","color":"pink"}]

# If no stage detected, show error (only in debug mode)
execute if score #debug_mode dcm_debug matches 1 if score @s dcm_stage matches 0 run tellraw @a [{"text":"[DCM ERROR] HP outside all ranges: ","color":"red"},{"score":{"name":"@s","objective":"dcm_random"},"color":"white"}]