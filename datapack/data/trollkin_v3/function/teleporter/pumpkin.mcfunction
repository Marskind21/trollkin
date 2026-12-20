advancement revoke @s only trollkin_v3:trollkin/internal/teleporter/pumpkin

place template trollkin_v3:arena ~-16 -4 ~-16
execute positioned ~-4 0 ~ summon minecraft:evoker run data merge entity @s {PersistenceRequired:1b,equipment:{head:{id:"minecraft:carved_pumpkin",count:1}},active_effects:[{id:"minecraft:fire_resistance",amplifier:0,duration:-1,show_particles:1b},{id:"minecraft:weaving",amplifier:0,duration:-1,show_particles:1b},{id:"minecraft:regeneration",amplifier:2,duration:2400,show_particles:1b}]}
execute positioned ~ 0 ~-4 summon minecraft:witch run data merge entity @s {PersistenceRequired:1b,equipment:{head:{id:"minecraft:carved_pumpkin",count:1}},active_effects:[{id:"minecraft:fire_resistance",amplifier:0,duration:-1,show_particles:1b},{id:"minecraft:weaving",amplifier:0,duration:-1,show_particles:1b},{id:"minecraft:regeneration",amplifier:2,duration:2400,show_particles:1b}]}
execute positioned ~4 0 ~ summon minecraft:illusioner run data merge entity @s {PersistenceRequired:1b,equipment:{head:{id:"minecraft:carved_pumpkin",count:1}},active_effects:[{id:"minecraft:fire_resistance",amplifier:0,duration:-1,show_particles:1b},{id:"minecraft:weaving",amplifier:0,duration:-1,show_particles:1b},{id:"minecraft:regeneration",amplifier:2,duration:2400,show_particles:1b}]}

tp @s ~ 0 ~

advancement grant @s only trollkin_v3:trollkin/teleporter_pumpkin_arena
