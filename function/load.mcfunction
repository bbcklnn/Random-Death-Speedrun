# Инициализация датапака
function deathrace:setup/objectives
function deathrace:setup/constants
function deathrace:setup/names

# Состояние игры: 0 = раунд не идёт, 1 = раунд идёт
scoreboard players add #state dr_state 0
scoreboard players add #timer dr_state 0
scoreboard players add #mode dr_state 0
scoreboard players add #max dr_state 0

# Если датапак перезагрузили посреди раунда — корректно закрываем его
execute if score #state dr_state matches 1 run tellraw @a [{"text":"[Race to Die] ","color":"dark_purple","bold":true},{"text":"Datapack reloaded — round reset.","color":"red"}]
execute if score #state dr_state matches 1 run function deathrace:game/finish

# Заводим счёт всем, кто онлайн
scoreboard players add @a dr_score 0

# Разрешаем триггеры (работают у игроков БЕЗ прав оператора)
scoreboard players enable @a start_game
scoreboard players enable @a stop_game
scoreboard players enable @a show_scores
scoreboard players enable @a game_help

tellraw @a [{"text":"[Race to Die] ","color":"dark_purple","bold":true},{"text":"Loaded. Start: ","color":"gray"},{"text":"/trigger start_game set 1..4","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger start_game set 1"}},{"text":" | Help: ","color":"gray"},{"text":"/trigger game_help","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger game_help"}}]
