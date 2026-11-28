# runs as a player who disconnected and came back
scoreboard players set @s br_left 0

# was not racing or in practice when they left: do nothing
execute unless score @s br_in_game matches 1 unless score @s br_practice matches 1 run return 0

# TODO temporary: confirms the guard works, remove once the reset is in place
tellraw @s {text: "[boatracing] rejoin mitt i en omgång upptäckt", color: "gray"}
