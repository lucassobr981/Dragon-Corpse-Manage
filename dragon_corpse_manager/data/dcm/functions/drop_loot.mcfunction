# Main drop function - NO DEBUG MESSAGES (already shown before)

# Stage 1: 0-5 bones + 1 skull
execute if score @s dcm_stage matches 1 run function dcm:drop_stage1

# Stage 2: 2-10 bones + 1 skull
execute if score @s dcm_stage matches 2 run function dcm:drop_stage2

# Stage 3: 10-30 scales, 5-18 bones, 1 heart, 1 skull
execute if score @s dcm_stage matches 3 run function dcm:drop_stage3

# Stage 4: 20-60 scales, 8-28 bones, 1 heart, 1 skull, 1-2 eggs (females only)
execute if score @s dcm_stage matches 4 run function dcm:drop_stage4

# Stage 5: 30-120 scales, 15-46 bones, 1 heart, 1 skull, 1-3 eggs (females only)
execute if score @s dcm_stage matches 5 run function dcm:drop_stage5

# Experience based on stage
execute if score @s dcm_stage matches 1 run summon experience_orb ~ ~1 ~ {Value:50}
execute if score @s dcm_stage matches 2 run summon experience_orb ~ ~1 ~ {Value:75}
execute if score @s dcm_stage matches 3 run summon experience_orb ~ ~1 ~ {Value:125}
execute if score @s dcm_stage matches 4 run summon experience_orb ~ ~1 ~ {Value:200}
execute if score @s dcm_stage matches 5 run summon experience_orb ~ ~1 ~ {Value:300}