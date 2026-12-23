
#> random_mob_sizes:apply_new_scale_using_macro
#
# @executed	as @e[type=!player,tag=!...,predicate=random_mob_sizes:has_brain]
#
# @within	random_mob_sizes:apply_random_size with storage random_mob_sizes:macro
#
# @args		scale (unknown)
#			scale_minus_one (unknown)
#

# Apply scale
$attribute @s scale base set $(scale)

# Apply health scale if enabled (health is read first, since a lower maximum clamps it)
execute store result score #health random_mob_sizes.sizes run data get entity @s Health 1000
$execute if data storage random_mob_sizes:temp mob_config{health_scale:true} run attribute @s minecraft:max_health modifier add random_mob_sizes:health_scale $(scale_minus_one) add_multiplied_base
$execute store result storage random_mob_sizes:temp health double $(scale) run scoreboard players get #health random_mob_sizes.sizes
execute if data storage random_mob_sizes:temp mob_config{health_scale:true} store result entity @s Health float 0.001 run data get storage random_mob_sizes:temp health

# Apply speed scale if enabled
$execute if data storage random_mob_sizes:temp mob_config{speed_scale:true} run attribute @s minecraft:movement_speed modifier add random_mob_sizes:speed_scale $(scale_minus_one) add_multiplied_base

# Apply damage scale if enabled
$execute if data storage random_mob_sizes:temp mob_config{damage_scale:true} run attribute @s minecraft:attack_damage modifier add random_mob_sizes:damage_scale $(scale_minus_one) add_multiplied_base

