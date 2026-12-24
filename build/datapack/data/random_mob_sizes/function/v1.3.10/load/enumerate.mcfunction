
#> random_mob_sizes:v1.3.10/load/enumerate
#
# @within	#random_mob_sizes:enumerate
#

# If current major is too low, take this whole version, so an older version's minor and patch do not stay
execute unless score #random_mob_sizes.major load.status matches 1.. run scoreboard players set #random_mob_sizes.patch load.status 10
execute unless score #random_mob_sizes.major load.status matches 1.. run scoreboard players set #random_mob_sizes.minor load.status 3
execute unless score #random_mob_sizes.major load.status matches 1.. run scoreboard players set #random_mob_sizes.major load.status 1

# If current minor is too low, take this minor and its patch (only if major is correct)
execute if score #random_mob_sizes.major load.status matches 1 unless score #random_mob_sizes.minor load.status matches 3.. run scoreboard players set #random_mob_sizes.patch load.status 10
execute if score #random_mob_sizes.major load.status matches 1 unless score #random_mob_sizes.minor load.status matches 3.. run scoreboard players set #random_mob_sizes.minor load.status 3

# If current patch is too low, set it to the current patch (only if major and minor are correct)
execute if score #random_mob_sizes.major load.status matches 1 if score #random_mob_sizes.minor load.status matches 3 unless score #random_mob_sizes.patch load.status matches 10.. run scoreboard players set #random_mob_sizes.patch load.status 10

