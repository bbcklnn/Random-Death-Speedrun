advancement revoke @s only deathrace:deaths/d14
execute if score #state dr_state matches 1 if entity @s[tag=dr_player,tag=dr_near_tnt] run scoreboard players set @s dr_cause 14
execute if score #state dr_state matches 1 if entity @s[tag=dr_player,tag=dr_near_tnt] if score @s dr_id matches 14 run function deathrace:game/mark_hit
