tellraw @s {translate:"trollkin_v3.message.gods.punishment2.1",color:"red"}
#effect give @s minecraft:darkness 300 0 true
function trollkin_v3:post_effect/random
scoreboard players set @s trollkin_v3.post_effect 6000
tag @s remove trollkin_v3.gods.punishment_2
tag @s add trollkin_v3.gods.punishment_2.part2
schedule function trollkin_v3:angry_gods/next_punishment 3s
