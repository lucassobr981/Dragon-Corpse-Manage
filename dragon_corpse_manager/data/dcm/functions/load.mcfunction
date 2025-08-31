scoreboard objectives add dcm_timer dummy
scoreboard objectives add dcm_health dummy
scoreboard objectives add dcm_sneak minecraft.custom:minecraft.sneak_time
scoreboard objectives add dcm_sneak_prev dummy
scoreboard objectives add dcm_stage dummy
scoreboard objectives add dcm_gender dummy
scoreboard objectives add dcm_random dummy
scoreboard objectives add dcm_debug dummy "Debug Mode"

# Set debug off by default
scoreboard players set #debug_mode dcm_debug 0

tellraw @a {"text":"[DCM] Dragon Corpse Manager loaded! Hold Shift near dead dragon to harvest","color":"green"}
tellraw @a {"text":"[DCM] Use '/function dcm:debug_on' or '/function dcm:debug_off' to toggle debug","color":"yellow"}