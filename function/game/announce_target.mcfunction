function deathrace:ui/prepare_name
tellraw @s [{"text":"[YOUR TARGET] ","color":"red","bold":true},{"nbt":"current.name","storage":"deathrace:data","color":"gold","bold":true},{"text":"  (ID ","color":"dark_gray"},{"score":{"name":"@s","objective":"dr_id"},"color":"dark_gray"},{"text":")","color":"dark_gray"}]
