advancement revoke @s only deathrace:deaths/d33
execute if score #state dr_state matches 1 if entity @s[tag=dr_player,tag=!dr_near_tnt] run scoreboard players set @s dr_cause 33
execute if score #state dr_state matches 1 if entity @s[tag=dr_player,tag=!dr_near_tnt] if score @s dr_id matches 33 run function deathrace:game/mark_hit
