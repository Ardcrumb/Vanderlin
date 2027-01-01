/datum/objective_quest_driver/town_objective/area
	abstract_type = /datum/objective_quest_driver/town_objective/area
	/// The area type this driver manages
	var/list/area_types = list()
	/// real list of our area types
	var/list/real_areas = list()

/datum/objective_quest_driver/town_objective/area/New()
	. = ..()
	if(!length(area_types))
		return
	for(var/area/A as anything in GLOB.areas)
		if(is_type_in_list(A, area_types))
			real_areas |= A
	setup_stages()

/datum/objective_quest_driver/town_objective/area/proc/setup_stages()
	return
