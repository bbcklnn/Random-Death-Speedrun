# Общий таймер раунда
scoreboard players add #timer dr_state 1
function deathrace:game/calc_time

# Метка «рядом заведённый динамит» — точное отличие TNT от других взрывов
tag @a remove dr_near_tnt
execute as @e[type=minecraft:tnt] at @s run tag @a[distance=..16] add dr_near_tnt
execute as @e[type=minecraft:tnt_minecart] at @s run tag @a[distance=..16] add dr_near_tnt

# Если все участники вышли — раунд отменяется
scoreboard players set #online_p dr_tmp 0
execute as @a[tag=dr_player] run scoreboard players add #online_p dr_tmp 1
execute if score #online_p dr_tmp matches 0 run tellraw @a [{"text":"[Race to Die] ","color":"dark_purple","bold":true},{"text":"All participants left — round cancelled.","color":"red"}]
execute if score #online_p dr_tmp matches 0 run function deathrace:game/finish

# Проверка смертей и личный actionbar
execute if score #state dr_state matches 1 as @a[tag=dr_player] run function deathrace:game/player_tick
