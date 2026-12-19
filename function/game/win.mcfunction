# Останавливаем раунд и таймер
scoreboard players set #state dr_state 0
scoreboard players add @s dr_score 1
function deathrace:game/calc_time
function deathrace:ui/prepare_name

execute if score #sec dr_tmp matches 0..9 run tellraw @a [{"text":"[Race to Die] ","color":"dark_purple","bold":true},{"selector":"@s","color":"green","bold":true},{"text":" WON! Method: ","color":"gray"},{"nbt":"current.name","storage":"deathrace:data","color":"gold","bold":true},{"text":" | Time: ","color":"gray"},{"score":{"name":"#min","objective":"dr_tmp"},"color":"aqua","bold":true},{"text":":0","color":"aqua","bold":true},{"score":{"name":"#sec","objective":"dr_tmp"},"color":"aqua","bold":true}]
execute if score #sec dr_tmp matches 10..59 run tellraw @a [{"text":"[Race to Die] ","color":"dark_purple","bold":true},{"selector":"@s","color":"green","bold":true},{"text":" WON! Method: ","color":"gray"},{"nbt":"current.name","storage":"deathrace:data","color":"gold","bold":true},{"text":" | Time: ","color":"gray"},{"score":{"name":"#min","objective":"dr_tmp"},"color":"aqua","bold":true},{"text":":","color":"aqua","bold":true},{"score":{"name":"#sec","objective":"dr_tmp"},"color":"aqua","bold":true}]
tellraw @s [{"text":"+1 point. Total wins: ","color":"green"},{"score":{"name":"@s","objective":"dr_score"},"color":"gold","bold":true}]

title @a times 10 70 20
title @a subtitle [{"selector":"@s","color":"green"},{"text":" — ","color":"gray"},{"nbt":"current.name","storage":"deathrace:data","color":"yellow"}]
title @a title {"text":"VICTORY!","color":"gold","bold":true}
execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1

function deathrace:game/finish
