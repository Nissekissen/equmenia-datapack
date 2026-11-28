# runs as a player who disconnected and came back
scoreboard players set @s br_left 0

# was not racing or in practice when they left: do nothing
execute unless score @s br_in_game matches 1 unless score @s br_practice matches 1 run return 0

# leave the run / practice mode; Multiverse has already put them in the lobby, so no teleport here
# (time and splits are reset by checkpoints/start/start when the next run begins)
scoreboard players set @s br_in_game 0
scoreboard players set @s br_practice 0
scoreboard players set @s checkpoint 0
clear @s
