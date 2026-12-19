scoreboard players set #state dr_state 0
tellraw @a [{"text":"[Race to Die] ","color":"dark_purple","bold":true},{"text":"Round stopped early by ","color":"red"},{"selector":"@s","color":"yellow"},{"text":". No winner.","color":"red"}]
title @a times 10 50 20
title @a subtitle {"text":"No winner","color":"gray"}
title @a title {"text":"ROUND STOPPED","color":"red","bold":true}
function deathrace:game/finish
