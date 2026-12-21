advancement revoke @s only trollkin_v3:trollkin/internal/crafted_soul_block

tag @s add trollkin_v3.current_player
execute positioned ~2 ~ ~ summon minecraft:mannequin run function trollkin_v3:player_ghosts/finish_summoning
execute positioned ~-2 ~ ~ summon minecraft:mannequin run function trollkin_v3:player_ghosts/finish_summoning
execute positioned ~ ~ ~2 summon minecraft:mannequin run function trollkin_v3:player_ghosts/finish_summoning
execute positioned ~ ~ ~-2 summon minecraft:mannequin run function trollkin_v3:player_ghosts/finish_summoning
execute positioned ~1 ~ ~1 summon minecraft:mannequin run function trollkin_v3:player_ghosts/finish_summoning
execute positioned ~-1 ~ ~1 summon minecraft:mannequin run function trollkin_v3:player_ghosts/finish_summoning
execute positioned ~1 ~ ~-1 summon minecraft:mannequin run function trollkin_v3:player_ghosts/finish_summoning
execute positioned ~-1 ~ ~-1 summon minecraft:mannequin run function trollkin_v3:player_ghosts/finish_summoning
tag @s remove trollkin_v3.current_player
