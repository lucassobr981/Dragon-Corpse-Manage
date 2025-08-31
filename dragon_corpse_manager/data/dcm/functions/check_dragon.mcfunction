# Store current health
execute store result score @s dcm_health run data get entity @s Health

# If dragon is dead (0 health), start timer and store data with correct NBT paths
execute if score @s dcm_health matches 0 unless score @s dcm_timer matches 0.. run scoreboard players set @s dcm_timer 0

# Try different NBT paths for stage detection
execute if score @s dcm_health matches 0 unless score @s dcm_stage matches 1.. store result score @s dcm_stage run data get entity @s DragonStage
execute if score @s dcm_health matches 0 unless score @s dcm_stage matches 1.. store result score @s dcm_stage run data get entity @s Stage
execute if score @s dcm_health matches 0 unless score @s dcm_stage matches 1.. store result score @s dcm_stage run data get entity @s dragonStage
execute if score @s dcm_health matches 0 unless score @s dcm_stage matches 1.. store result score @s dcm_stage run data get entity @s stage

# Try different NBT paths for gender detection (1 = female, 0 = male)
execute if score @s dcm_health matches 0 unless score @s dcm_gender matches 0.. store result score @s dcm_gender run data get entity @s Gender
execute if score @s dcm_health matches 0 unless score @s dcm_gender matches 0.. store result score @s dcm_gender run data get entity @s gender
execute if score @s dcm_health matches 0 unless score @s dcm_gender matches 0.. store result score @s dcm_gender run data get entity @s isFemale

# Fallback: if stage still not detected, set to stage 3 (reasonable default)
execute if score @s dcm_health matches 0 unless score @s dcm_stage matches 1.. run scoreboard players set @s dcm_stage 3

# Increment timer for dead dragons
execute if score @s dcm_health matches 0 run scoreboard players add @s dcm_timer 1

# Auto despawn after 30 seconds (600 ticks)
execute if score @s dcm_health matches 0 if score @s dcm_timer matches 600.. run function dcm:auto_despawn

# Reset scores if dragon is alive again
execute unless score @s dcm_health matches 0 if score @s dcm_timer matches 0.. run scoreboard players reset @s dcm_timer
execute unless score @s dcm_health matches 0 if score @s dcm_stage matches 0.. run scoreboard players reset @s dcm_stage
execute unless score @s dcm_health matches 0 if score @s dcm_gender matches 0.. run scoreboard players reset @s dcm_gender