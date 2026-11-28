# runs as a player who disconnected and came back
scoreboard players set @s br_left 0

# TODO step 1 only: confirms detection works, remove once the reset is in place
tellraw @s {text: "[boatracing] rejoin upptäckt", color: "gray"}
