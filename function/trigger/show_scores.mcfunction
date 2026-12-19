scoreboard players set @s show_scores 0
scoreboard players enable @s show_scores
tag @s add dr_req
tellraw @s [{"text":"===== SCORES (wins) =====","color":"dark_purple","bold":true}]
execute as @a[scores={dr_score=0..}] run tellraw @a[tag=dr_req] [{"text":" • ","color":"gray"},{"selector":"@s","color":"yellow"},{"text":" — ","color":"gray"},{"score":{"name":"@s","objective":"dr_score"},"color":"gold","bold":true}]
tag @s remove dr_req
