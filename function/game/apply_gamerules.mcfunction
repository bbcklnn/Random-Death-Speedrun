# Запоминаем текущие значения, чтобы вернуть их после раунда
execute store result score #gr_respawn dr_cfg run gamerule doImmediateRespawn
execute store result score #gr_announce dr_cfg run gamerule announceAdvancements
execute store result score #gr_keep dr_cfg run gamerule keepInventory
# Приватность + мгновенный респавн при «неправильной» смерти
gamerule showDeathMessages false
gamerule doImmediateRespawn true
gamerule announceAdvancements false
gamerule keepInventory true
