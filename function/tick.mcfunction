# Каждый тик разрешаем триггеры всем игрокам
scoreboard players enable @a start_game
scoreboard players enable @a stop_game
scoreboard players enable @a show_scores
scoreboard players enable @a game_help

# Обработка нажатых триггеров
execute as @a unless score @s game_help matches 0 run function deathrace:trigger/game_help
execute as @a unless score @s show_scores matches 0 run function deathrace:trigger/show_scores
execute as @a unless score @s stop_game matches 0 run function deathrace:trigger/stop_game
execute as @a unless score @s start_game matches 0 run function deathrace:trigger/start_game

# Игровой тик
execute if score #state dr_state matches 1 run function deathrace:game/tick
