# Достаём название смерти по личному ID игрока (индекс списка = ID - 1)
scoreboard players operation #idx dr_tmp = @s dr_id
scoreboard players remove #idx dr_tmp 1
execute store result storage deathrace:data args.idx int 1 run scoreboard players get #idx dr_tmp
function deathrace:ui/lookup_name with storage deathrace:data args
