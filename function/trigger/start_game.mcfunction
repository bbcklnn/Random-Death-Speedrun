scoreboard players operation #mode_in dr_tmp = @s start_game
scoreboard players set @s start_game 0
scoreboard players enable @s start_game
execute if score #state dr_state matches 1 run tellraw @s [{"text":"A round is already running! Stop it: ","color":"red"},{"text":"/trigger stop_game","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger stop_game"}}]
execute if score #state dr_state matches 0 unless score #mode_in dr_tmp matches 1..4 run tellraw @s [{"text":"Invalid mode! Use: ","color":"red"},{"text":"/trigger start_game set <1|2|3|4>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger start_game set 1"}}]
execute if score #state dr_state matches 0 if score #mode_in dr_tmp matches 1..4 run function deathrace:game/start
