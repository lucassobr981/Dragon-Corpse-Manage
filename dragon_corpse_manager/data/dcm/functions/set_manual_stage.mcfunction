# Manual stage setter for testing
execute as @e[type=iceandfire:fire_dragon,distance=..10,limit=1,sort=nearest] run scoreboard players set @s dcm_stage 1
execute as @e[type=iceandfire:ice_dragon,distance=..10,limit=1,sort=nearest] run scoreboard players set @s dcm_stage 2
execute as @e[type=iceandfire:lightning_dragon,distance=..10,limit=1,sort=nearest] run scoreboard players set @s dcm_stage 3

tellraw @s {"text":"Manual stages set for testing!","color":"green"}