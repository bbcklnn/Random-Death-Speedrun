advancement revoke @s only deathrace:deaths/d09
execute if score #state dr_state matches 1 if entity @s[tag=dr_player] run scoreboard players set @s dr_cause 9
execute if score #state dr_state matches 1 if entity @s[tag=dr_player] if score @s dr_id matches 9 run function deathrace:game/mark_hit
