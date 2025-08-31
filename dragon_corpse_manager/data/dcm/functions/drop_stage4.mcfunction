# Stage 4: 20-60 scales, 8-28 bones, 1 heart, 1 skull, 1-2 eggs (females only)

# Always drop heart and skull
execute if entity @s[type=iceandfire:fire_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:fire_dragon_heart",Count:1b}}
execute if entity @s[type=iceandfire:fire_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:fire_dragon_skull",Count:1b}}

execute if entity @s[type=iceandfire:ice_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:ice_dragon_heart",Count:1b}}
execute if entity @s[type=iceandfire:ice_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:ice_dragon_skull",Count:1b}}

execute if entity @s[type=iceandfire:lightning_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:lightning_dragon_heart",Count:1b}}
execute if entity @s[type=iceandfire:lightning_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:lightning_dragon_skull",Count:1b}}

# Random bones 8-28
execute store result score @s dcm_random run random value 8..28
execute if score @s dcm_random matches 8.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:8b}}
execute if score @s dcm_random matches 16.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:8b}}
execute if score @s dcm_random matches 24.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:4b}}

# Random scales 20-60
execute store result score @s dcm_random run random value 20..60
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 20.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:20b}}
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 40.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:20b}}
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 60.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:20b}}

execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 20.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:20b}}
execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 40.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:20b}}
execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 60.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:20b}}

execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 20.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:20b}}
execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 40.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:20b}}
execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 60.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:20b}}

# Eggs for females only (1-2)
execute if score @s dcm_gender matches 1 store result score @s dcm_random run random value 1..2
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 1.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_red",Count:1b}}
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 2.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_red",Count:1b}}

execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 1.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_blue",Count:1b}}
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 2.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_blue",Count:1b}}

execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 1.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_electric",Count:1b}}
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 2.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_electric",Count:1b}}