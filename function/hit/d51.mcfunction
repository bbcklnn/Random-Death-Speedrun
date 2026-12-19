advancement revoke @s only deathrace:deaths/d51
execute if score #state dr_state matches 1 if entity @s[tag=dr_player] run scoreboard players set @s dr_cause 51
execute if score #state dr_state matches 1 if entity @s[tag=dr_player] if score @s dr_id matches 51 run function deathrace:game/mark_hit
