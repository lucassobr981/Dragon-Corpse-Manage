# Stage 3: 10-30 scales, 5-18 bones, 1 heart, 1 skull

# Always drop heart and skull
execute if entity @s[type=iceandfire:fire_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:fire_dragon_heart",Count:1b}}
execute if entity @s[type=iceandfire:fire_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:fire_dragon_skull",Count:1b}}

execute if entity @s[type=iceandfire:ice_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:ice_dragon_heart",Count:1b}}
execute if entity @s[type=iceandfire:ice_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:ice_dragon_skull",Count:1b}}

execute if entity @s[type=iceandfire:lightning_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:lightning_dragon_heart",Count:1b}}
execute if entity @s[type=iceandfire:lightning_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:lightning_dragon_skull",Count:1b}}

# Random bones 5-18
execute store result score @s dcm_random run random value 5..18
execute if score @s dcm_random matches 5.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:5b}}
execute if score @s dcm_random matches 10.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:5b}}
execute if score @s dcm_random matches 15.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:3b}}

# Random scales 10-30
execute store result score @s dcm_random run random value 10..30
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 10.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:10b}}
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 20.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:10b}}
execute if entity @s[type=iceandfire:fire_dragon] if score @s dcm_random matches 30.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_red",Count:10b}}

execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 10.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:10b}}
execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 20.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:10b}}
execute if entity @s[type=iceandfire:ice_dragon] if score @s dcm_random matches 30.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_blue",Count:10b}}

execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 10.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:10b}}
execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 20.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:10b}}
execute if entity @s[type=iceandfire:lightning_dragon] if score @s dcm_random matches 30.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragonscales_electric",Count:10b}}