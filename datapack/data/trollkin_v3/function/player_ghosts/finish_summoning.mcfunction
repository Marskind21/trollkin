data modify entity @s profile.id set from entity @p[tag=trollkin_v3.current_player] UUID
data modify entity @s NoGravity set value 1b
data modify entity @s equipment set from entity @p[tag=trollkin_v3.current_player] equipment
data modify entity @s CustomName set value {translate:"trollkin_v3.spooky_ghost"}
data modify entity @s CustomNameVisible set value 1b
data modify entity @s hide_description set value 1b
effect give @s minecraft:regeneration infinite 0 true
tag @s add trollkin_v3.player_ghost
