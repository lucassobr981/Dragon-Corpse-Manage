# Stage 5: 30-120 scales, 15-46 bones, 1 heart, 1 skull, 1-3 eggs (females only)

# Always drop heart and skull
execute if entity @s[type=iceandfire:fire_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:fire_dragon_heart",Count:1b}}
execute if entity @s[type=iceandfire:fire_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:fire_dragon_skull",Count:1b}}

execute if entity @s[type=iceandfire:ice_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:ice_dragon_heart",Count:1b}}
execute if entity @s[type=iceandfire:ice_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:ice_dragon_skull",Count:1b}}

execute if entity @s[type=iceandfire:lightning_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:lightning_dragon_heart",Count:1b}}
execute if entity @s[type=iceandfire:lightning_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:lightning_dragon_skull",Count:1b}}

# Random bones 15-46
execute store result score @s dcm_random run random value 15..46
execute if score @s dcm_random matches 15.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:15b}}
execute if score @s dcm_random matches 30.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:15b}}
execute if score @s dcm_random matches 45.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:1b}}

# Random scales 30-120
execute store result score @s dcm_random run random value 30..120
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 30.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:30b}}
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 60.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:30b}}
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 90.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:30b}}
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 120.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:30b}}

execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 30.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:30b}}
execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 60.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:30b}}
execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 90.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:30b}}
execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 120.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:30b}}

execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 30.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:30b}}
execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 60.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:30b}}
execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 90.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:30b}}
execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 120.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:30b}}

# Eggs for females only (1-3)
execute if score @s dcm_gender matches 1 store result score @s dcm_random run random value 1..3
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 1.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_red",Count:1b}}
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 2.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_red",Count:1b}}
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 3.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_red",Count:1b}}

execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 1.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_blue",Count:1b}}
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 2.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_blue",Count:1b}}
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 3.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_blue",Count:1b}}

execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 1.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_electric",Count:1b}}
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 2.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_electric",Count:1b}}
execute if score @s dcm_gender matches 1 if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 3.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonegg_electric",Count:1b}}