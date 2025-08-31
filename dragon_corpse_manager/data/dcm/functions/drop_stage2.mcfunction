# Stage 2: 2-10 bones + 1 skull (skull added for collection)
execute store result score @s dcm_random run random value 2..10
execute if score @s dcm_random matches 2.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:2b}}
execute if score @s dcm_random matches 3.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:1b}}
execute if score @s dcm_random matches 4.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:1b}}
execute if score @s dcm_random matches 5.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:1b}}
execute if score @s dcm_random matches 6.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:1b}}
execute if score @s dcm_random matches 7.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:1b}}
execute if score @s dcm_random matches 8.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:1b}}
execute if score @s dcm_random matches 9.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:1b}}
execute if score @s dcm_random matches 10.. run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:dragon_bone",Count:1b}}

# Always drop skull
execute if entity @s[type=iceandfire:fire_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:fire_dragon_skull",Count:1b}}
execute if entity @s[type=iceandfire:ice_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:ice_dragon_skull",Count:1b}}
execute if entity @s[type=iceandfire:lightning_dragon] run summon item ~ ~0.5 ~ {Item:{id:"iceandfire:lightning_dragon_skull",Count:1b}}