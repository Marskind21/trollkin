scoreboard players remove @s trollkin_v3.post_effect 1
execute if score @s trollkin_v3.post_effect matches ..0 run posteffect clear @s
execute if score @s trollkin_v3.post_effect matches ..0 run scoreboard players reset @s trollkin_v3.post_effect
