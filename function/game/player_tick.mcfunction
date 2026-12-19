# Умер ли игрок за прошедший тик?
scoreboard players operation #died dr_tmp = @s dr_deaths
scoreboard players operation #died dr_tmp -= @s dr_deaths_prev
# Победа: реальная смерть + сработало достижение ЕГО цели + последняя причина урона = его ID
execute if score #state dr_state matches 1 if score #died dr_tmp matches 1.. if score @s dr_hit matches 1 if score @s dr_cause = @s dr_id run function deathrace:game/win
# Сброс меток прошедшего тика (несмертельный урон не должен засчитываться позже)
scoreboard players set @s dr_hit 0
scoreboard players set @s dr_cause 0
scoreboard players operation @s dr_deaths_prev = @s dr_deaths
# Сброс накопленного прогресса ID 43 (своя стрела / свой трезубец)
advancement revoke @s only deathrace:deaths/d43
# Личная строка: цель + таймер, только самому игроку
execute if score #state dr_state matches 1 run function deathrace:ui/actionbar
