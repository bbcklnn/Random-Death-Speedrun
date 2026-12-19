# Считаем участников (наблюдатели не в счёт)
scoreboard players set #online dr_tmp 0
execute as @a[gamemode=!spectator] run scoreboard players add #online dr_tmp 1
execute if score #online dr_tmp matches ..1 run tellraw @s [{"text":"Need at least 2 players online (not in spectator mode). Now: ","color":"red"},{"score":{"name":"#online","objective":"dr_tmp"},"color":"yellow"}]
execute if score #online dr_tmp matches 2.. run function deathrace:game/start_ok
