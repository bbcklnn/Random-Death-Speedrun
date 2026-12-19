gamerule showDeathMessages true
execute if score #gr_respawn dr_cfg matches 1 run gamerule doImmediateRespawn true
execute if score #gr_respawn dr_cfg matches 0 run gamerule doImmediateRespawn false
execute if score #gr_announce dr_cfg matches 1 run gamerule announceAdvancements true
execute if score #gr_announce dr_cfg matches 0 run gamerule announceAdvancements false
execute if score #gr_keep dr_cfg matches 1 run gamerule keepInventory true
execute if score #gr_keep dr_cfg matches 0 run gamerule keepInventory false
