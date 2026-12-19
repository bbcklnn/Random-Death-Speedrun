scoreboard players set @s stop_game 0
scoreboard players enable @s stop_game
execute if score #state dr_state matches 0 run tellraw @s [{"text":"No round is running right now. Start one: ","color":"red"},{"text":"/trigger start_game set 1..4","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger start_game set 1"}}]
execute if score #state dr_state matches 1 run function deathrace:game/stop
