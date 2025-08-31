# Check all dragons for death status
execute as @e[type=iceandfire:fire_dragon] at @s run function dcm:check_dragon
execute as @e[type=iceandfire:ice_dragon] at @s run function dcm:check_dragon
execute as @e[type=iceandfire:lightning_dragon] at @s run function dcm:check_dragon

# Detect ONLY the first sneak press (when sneak goes from 0 to 1+)
execute as @a[scores={dcm_sneak=1..,dcm_sneak_prev=0}] at @s run function dcm:detect_sneak

# Update previous sneak value for next tick
scoreboard players operation @a dcm_sneak_prev = @a dcm_sneak

# Reset sneak counter to prevent continuous detection
scoreboard players set @a[scores={dcm_sneak=1..}] dcm_sneak 0