#
# Description:	Sets the data for item in-hand
# Called by:	custom_roleplay_data:num_trigger
# Entity @s:	none
#
# Sets CustomModelData to item
# The trigger stores the "number" into the scoreboard; first we need to move it to a "Storage". We are also
#  casting an "int" to a "float"
execute store result storage custom_roleplay_data:number item_float_val float 1.0 run scoreboard players get @s CustomModelData
# Now we call the item_modifier to replace the "custom_model_data" value with the number in the storage
item modify entity @s weapon.mainhand custom_roleplay_data:copy_data
title @s actionbar \
    [\
        {\
            "text": "Set CustomModelData to ", "color": "green"\
        }, \
        {\
            "score": {\
                "name": "@s",\
                "objective": "CustomModelData"\
            },\
            "color": "aqua"\
        }\
    ]
# removes required xp
function custom_roleplay_data:subtract_levels with storage custom_roleplay_data:config {}
# plays sound
execute at @s run playsound minecraft:block.anvil.use player @s ~ ~ ~ 0.4 0.6
