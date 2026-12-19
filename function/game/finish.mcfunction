scoreboard players set #state dr_state 0
function deathrace:game/restore_gamerules
title @a[tag=dr_player] actionbar {"text":""}
scoreboard players set @a[tag=dr_player] dr_id 0
scoreboard players set @a[tag=dr_player] dr_hit 0
scoreboard players set @a[tag=dr_player] dr_cause 0
tag @a remove dr_player
scoreboard players enable @a start_game
scoreboard players enable @a stop_game
scoreboard players enable @a show_scores
scoreboard players enable @a game_help
