# Disable debug mode
scoreboard players set #debug_mode dcm_debug 0
tellraw @s {"text":"=====================================================","color":"gold"}
tellraw @s {"text":"[DCM] Debug mode DISABLED","color":"red","bold":true}
tellraw @s {"text":"No more debug messages will show","color":"yellow"}
tellraw @s {"text":"Use '/function dcm:debug_on' to enable","color":"gray"}
tellraw @s {"text":"=====================================================","color":"gold"}