scoreboard players operation #total_sec dr_tmp = #timer dr_state
scoreboard players operation #total_sec dr_tmp /= #20 dr_const
scoreboard players operation #min dr_tmp = #total_sec dr_tmp
scoreboard players operation #min dr_tmp /= #60 dr_const
scoreboard players operation #sec dr_tmp = #total_sec dr_tmp
scoreboard players operation #sec dr_tmp %= #60 dr_const
