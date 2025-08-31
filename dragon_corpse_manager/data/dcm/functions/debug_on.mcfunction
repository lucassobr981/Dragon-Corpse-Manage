# Enable debug mode
scoreboard players set #debug_mode dcm_debug 1
tellraw @s {"text":"=====================================================","color":"gold"}
tellraw @s {"text":"[DCM] Debug mode ENABLED","color":"green","bold":true}
tellraw @s {"text":"Debug messages will now show when harvesting dragons","color":"yellow"}
tellraw @s {"text":"Use '/function dcm:debug_off' to disable","color":"gray"}
tellraw @s {"text":"=====================================================","color":"gold"}