# runs as a player who disconnected and came back
scoreboard players set @s br_left 0

# was not racing or in practice when they left: do nothing
execute unless score @s br_in_game matches 1 unless score @s br_practice matches 1 run return 0

# remove their boat: either still riding it, or left behind in another world
execute on vehicle run kill @s
scoreboard players operation #me br_id = @s br_id
execute as @e[type=spruce_boat] if score @s br_id = #me br_id run kill @s

# the server's join teleport to the lobby fails while riding a boat, so do it here
execute in minecraft:games run tp @s -226.5 -33 129.5

# leave the run / practice mode
# (time and splits are reset by checkpoints/start/start when the next run begins)
scoreboard players set @s br_in_game 0
scoreboard players set @s br_practice 0
scoreboard players set @s checkpoint 0
clear @s
