# Режим и верхняя граница ID
scoreboard players operation #mode dr_state = #mode_in dr_tmp
execute if score #mode dr_state matches 1 run scoreboard players set #max dr_state 16
execute if score #mode dr_state matches 2 run scoreboard players set #max dr_state 28
execute if score #mode dr_state matches 3 run scoreboard players set #max dr_state 38
execute if score #mode dr_state matches 4 run scoreboard players set #max dr_state 52
execute if score #mode dr_state matches 1 run data modify storage deathrace:data current.mode_name set value "Easy"
execute if score #mode dr_state matches 2 run data modify storage deathrace:data current.mode_name set value "Medium"
execute if score #mode dr_state matches 3 run data modify storage deathrace:data current.mode_name set value "Hard"
execute if score #mode dr_state matches 4 run data modify storage deathrace:data current.mode_name set value "Extreme"

# Участники раунда
tag @a[gamemode=!spectator] add dr_player
gamemode survival @a[tag=dr_player]
execute as @a[tag=dr_player] run scoreboard players operation @s dr_deaths_prev = @s dr_deaths
scoreboard players set @a[tag=dr_player] dr_hit 0
scoreboard players set @a[tag=dr_player] dr_cause 0
scoreboard players add @a[tag=dr_player] dr_score 0

# Личная тайная цель каждому (индивидуально, повторы разрешены)
execute as @a[tag=dr_player] if score #mode dr_state matches 1 store result score @s dr_id run random value 1..16
execute as @a[tag=dr_player] if score #mode dr_state matches 2 store result score @s dr_id run random value 1..28
execute as @a[tag=dr_player] if score #mode dr_state matches 3 store result score @s dr_id run random value 1..38
execute as @a[tag=dr_player] if score #mode dr_state matches 4 store result score @s dr_id run random value 1..52

# Gamerules на время раунда
function deathrace:game/apply_gamerules

# Таймер и запуск
scoreboard players set #timer dr_state 0
scoreboard players set #state dr_state 1
function deathrace:game/calc_time

# Общие объявления (без раскрытия целей)
tellraw @a [{"text":"===== RACE TO DIE =====","color":"dark_purple","bold":true}]
tellraw @a [{"text":"Mode: ","color":"gray"},{"nbt":"current.mode_name","storage":"deathrace:data","color":"yellow","bold":true},{"text":" | ID: 1-","color":"gray"},{"score":{"name":"#max","objective":"dr_state"},"color":"yellow"},{"text":" | Players: ","color":"gray"},{"score":{"name":"#online","objective":"dr_tmp"},"color":"yellow"}]
tellraw @a [{"text":"Everyone has a secret target — it is shown ONLY to you in the actionbar. Be the first to die exactly your own way!","color":"gray"}]
tellraw @a [{"text":"Stop: ","color":"gray"},{"text":"/trigger stop_game","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger stop_game"}},{"text":" | Scores: ","color":"gray"},{"text":"/trigger show_scores","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger show_scores"}}]

title @a[tag=dr_player] times 10 60 20
title @a[tag=dr_player] subtitle {"text":"Your target is in the line above your hotbar","color":"gray"}
title @a[tag=dr_player] title {"text":"ROUND STARTED!","color":"red","bold":true}
execute as @a[tag=dr_player] at @s run playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1 1.5

# Личное сообщение с целью (видит только сам игрок)
execute as @a[tag=dr_player] run function deathrace:game/announce_target
