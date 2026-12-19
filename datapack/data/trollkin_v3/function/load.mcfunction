scoreboard objectives add trollkin_v3.music dummy
scoreboard players set active trollkin_v3.music 0
scoreboard players set timer trollkin_v3.music 0
scoreboard players set track trollkin_v3.music 0
scoreboard players set speed trollkin_v3.music 0
scoreboard players reset prev_track trollkin_v3.music

scoreboard objectives add trollkin_v3.warning dummy
scoreboard players set NO_PACK?_timer trollkin_v3.warning 0
scoreboard players set NO_PACK? trollkin_v3.warning 0

scoreboard objectives add trollkin_v3.riding_time dummy

scoreboard objectives add trollkin_v3.real_size trigger
execute unless data storage trollkin_v3:real_scale scalefactor_list run data modify storage trollkin_v3:real_scale scalefactor_list set value []

scoreboard objectives add trollkin_v3.const dummy
scoreboard players set $1000000 trollkin_v3.const 1000000
scoreboard players set $180 trollkin_v3.const 180

scoreboard objectives add trollkin_v3.dev trigger

scoreboard objectives add trollkin_v3.state dummy
scoreboard players set pack_enabled trollkin_v3.state 0
function trollkin_v3:fetchr/other/item_pool_changed

scoreboard objectives add trollkin_v3.post_effect dummy
scoreboard players set random trollkin_v3.post_effect 0

#disable structure override
#schedule function trollkin_v3:fetchr/place_indestructible_blocks 5s
