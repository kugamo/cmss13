/obj/structure/multilevel_elevator_controller
	name = "elevator controller"
	desc = "A control panel for the freight elevators."
	icon = 'icons/obj/structures/elevator.dmi'
	icon_state = "control"
	density = FALSE
	anchored = TRUE
	pixel_y = 28
	var/datum/shuttle/elevator_platform/linked_platform

/obj/structure/multilevel_elevator_controller/Initialize(mapload, ...)
	. = ..()
	SSshuttle.elevator_controllers += src

/obj/structure/multilevel_elevator_controller/Destroy()
	SSshuttle.elevator_controllers -= src
	return ..()

/obj/structure/multilevel_elevator_controller/attack_hand(mob/user)
	if(!linked_platform)
		to_chat(user, SPAN_WARNING("This controller is not linked."))
		return
	tgui_interact(user)

/obj/structure/multilevel_elevator_controller/update_icon()
	icon_state = linked_platform?.moving ? "control_use" : "control"

/obj/structure/multilevel_elevator_controller/tgui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "MultiElevatorControl", name)
		ui.open()

/obj/structure/multilevel_elevator_controller/ui_data(mob/user)
	var/list/data = list()
	var/datum/shuttle/elevator_platform/plat = linked_platform
	if(!plat)
		return data

	data["my_id"] = plat.id
	data["moving"] = plat.moving
	data["current_stop"] = plat.current_stop_name
	data["emergency_stopped"] = plat.emergency_stopped

	var/list/stops = list()
	for(var/stop_name in SSshuttle.elevator_network)
		var/list/node = SSshuttle.elevator_network[stop_name]
		if(node["hidden"])
			continue

		var/list/horizontal = node["horizontal"]
		if(!islist(horizontal))
			horizontal = list()

		var/list/stop_data = list(
			"id" = stop_name,
			"name" = node["name"],
			"req_exclusive" = node["req_exclusive"],
			"above" = node["above"],
			"below" = node["below"],
			"horizontal" = horizontal.Copy(),
			"occupied_by" = node["occupied_by"]
		)
		stops += list(stop_data)
	data["stops"] = stops

	data["general_pos"] = SSshuttle.general_elevator?.current_stop_name
	data["req_pos"] = SSshuttle.req_elevator?.current_stop_name
	return data

/obj/structure/multilevel_elevator_controller/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/datum/shuttle/elevator_platform/plat = linked_platform
	switch(action)
		if("select_destination")
			var/stop_name = params["id"]
			if(SSshuttle.elevator_network[stop_name])
				plat.request_move(stop_name, usr)
			return TRUE
		if("emergency_stop")
			plat.emergency_stop()
			return TRUE
		if("preview_path")
			var/stop_name = params["id"]
			if(!SSshuttle.elevator_network[stop_name])
				return
			var/list/my_path = plat.calculate_path(plat.current_stop_name, stop_name)
			var/list/escape_path
			if(plat.id == ELEVATOR_REQUISITIONS)
				escape_path = SSshuttle.general_elevator?.calculate_escape_path(
					SSshuttle.general_elevator, my_path, stop_name
				)
			return list("my_path" = my_path, "escape_path" = escape_path)


////////////////// ELEVATOR PLATFORM //////////////////


/datum/shuttle/elevator_platform
	var/id = ELEVATOR_GENERAL
	var/current_stop_name
	var/target_stop_name
	var/list/path = list()          // list of area names
	var/moving = FALSE
	var/emergency_stopped = FALSE
	var/area/platform_area
	// ... existing visual vars ...

/datum/shuttle/elevator_platform/proc/request_move(destination_name, mob/user)
	notify_controllers()
	if(moving)
		return FALSE
	if(!can_go_to(destination_name))
		to_chat(user, SPAN_WARNING("Cannot travel to that stop."))
		return FALSE

	var/list/desired_path = calculate_path(current_stop_name, destination_name)
	if(!desired_path)
		return FALSE

	if(id == ELEVATOR_REQUISITIONS)
		var/datum/shuttle/elevator_platform/general = SSshuttle.general_elevator
		if(general && path_intersects(desired_path, general))
			var/escape = calculate_escape_path(general, desired_path, destination_name)
			if(escape)
				general.execute_path(escape)
			else
				to_chat(user, SPAN_WARNING("General elevator cannot clear the path."))
				return FALSE

	execute_path(desired_path)
	return TRUE

/datum/shuttle/elevator_platform/proc/notify_controllers()
	for(var/obj/structure/multilevel_elevator_controller/C in SSshuttle.elevator_controllers)
		if(C.linked_platform == src || !C.linked_platform)
			SStgui.update_uis(C)

/datum/shuttle/elevator_platform/proc/can_go_to(destination_name)
	var/list/node = SSshuttle.elevator_network[destination_name]
	if(!node)
		return FALSE
	if(node["occupied_by"] && node["occupied_by"] != id)
		return FALSE
	if(id == ELEVATOR_GENERAL && node["req_exclusive"])
		return FALSE
	return TRUE

/datum/shuttle/elevator_platform/proc/calculate_path(start_name, end_name)
	if(!start_name || !end_name || start_name == end_name)
		return null
	if(!SSshuttle.elevator_network[start_name] || !SSshuttle.elevator_network[end_name])
		return null

	var/list/queue = list(start_name)
	var/list/came_from = list()
	came_from[start_name] = null

	while(queue.len)
		var/current = queue[1]
		queue.Cut(1, 2)

		if(current == end_name)
			var/list/path = list()
			var/node = end_name
			while(node)
				path.Insert(1, node)
				node = came_from[node]
			return path

		for(var/neighbor in SSshuttle.get_neighbors(current))
			if(neighbor in came_from)
				continue
			var/list/nnode = SSshuttle.elevator_network[neighbor]
			if(id == ELEVATOR_GENERAL && nnode["occupied_by"] == ELEVATOR_REQUISITIONS)
				continue
			came_from[neighbor] = current
			queue += neighbor
	return null

/datum/shuttle/elevator_platform/proc/execute_path(list/path_names)
	path = path_names.Copy()
	INVOKE_ASYNC(src, PROC_REF(follow_path))

/datum/shuttle/elevator_platform/proc/follow_path()
	while(path.len && !emergency_stopped)
		var/next_name = path[1]
		path.Cut(1, 2)

		var/list/from_node = SSshuttle.elevator_network[current_stop_name]
		var/list/to_node = SSshuttle.elevator_network[next_name]
		var/area/from_area = from_node["area"]
		var/area/to_area = to_node["area"]

		if(from_area.z == to_area.z)
			do_horizontal_move(current_stop_name, next_name)
		else
			do_vertical_move(current_stop_name, next_name)

		current_stop_name = next_name
		notify_controllers()

	path.Cut()
	moving = FALSE
	notify_controllers()

/datum/shuttle/elevator_platform/proc/update_occupancy(from_name, towards_name)
	if(from_name && SSshuttle.elevator_network[from_name])
		SSshuttle.elevator_network[from_name]["occupied_by"] = null
	if(towards_name && SSshuttle.elevator_network[towards_name])
		SSshuttle.elevator_network[towards_name]["occupied_by"] = id
	current_stop_name = towards_name
	notify_controllers()

/datum/shuttle/elevator_platform/proc/do_vertical_move(from_name, towards_name)
	moving = TRUE
	raise_railings()

	var/list/from_node = SSshuttle.elevator_network[from_name]
	var/list/to_node = SSshuttle.elevator_network[towards_name]
	var/area/dest_area = to_node["area"]

	// Use the existing shuttle move() between the platform area and the destination area
	move(platform_area, dest_area)

	update_occupancy(from_name, towards_name)
	lower_railings()
	moving = FALSE

/datum/shuttle/elevator_platform/proc/do_horizontal_move(from_name, towards_name)
	// Same idea — if you still need step-by-step on the same z,
	// get the areas and use shuttle move or a short sequence of moves.
	do_vertical_move(from_name, towards_name) // or implement proper same-z shuttle move

/datum/shuttle/elevator_platform/proc/calculate_escape_path(datum/shuttle/elevator_platform/blocker, list/my_path, destination_name)
	var/escape_name
	var/list/dest_node = SSshuttle.elevator_network[destination_name]
	if(!dest_node)
		return null

	var/area/dest_area = dest_node["area"]
	if(!dest_area)
		return null

	if(dest_area.z != 2 && dest_area.z != 6)
		escape_name = find_stop_beyond(destination_name, blocker.current_stop_name)
	else
		escape_name = find_stop_off_maintenance(blocker.current_stop_name)

	if(!escape_name)
		return null
	return calculate_path(blocker.current_stop_name, escape_name)

/datum/shuttle/elevator_platform/proc/path_intersects(list/path, datum/shuttle/elevator_platform/other)
	if(!other || !other.current_stop_name)
		return FALSE
	return (other.current_stop_name in path)

/datum/shuttle/elevator_platform/proc/find_stop_beyond(destination_name, from_name)
	var/list/dest_node = SSshuttle.elevator_network[destination_name]
	var/list/from_node = SSshuttle.elevator_network[from_name]
	if(!dest_node || !from_node)
		return null

	var/dir = (dest_node["area"]:z > from_node["area"]:z) ? "above" : "below"
	var/cursor = destination_name
	while(cursor)
		var/list/cursor_node = SSshuttle.elevator_network[cursor]
		var/next = cursor_node[dir]
		if(!next)
			return cursor
		var/list/next_node = SSshuttle.elevator_network[next]
		if(!next_node["occupied_by"])
			return next
		cursor = next
	return null

/datum/shuttle/elevator_platform/proc/move_platform_to(destination_name)
	var/list/node = SSshuttle.elevator_network[destination_name]
	if(!node)
		return
	var/area/dest_area = node["area"]
	// Prefer the normal shuttle move:
	move(platform_area, dest_area)

/datum/shuttle/elevator_platform/proc/get_path_turfs(from_name, towards_name)
	var/list/from_node = SSshuttle.elevator_network[from_name]
	var/list/to_node = SSshuttle.elevator_network[towards_name]
	if(!from_node || !to_node)
		return list()

	var/area/from_area = from_node["area"]
	var/area/to_area = to_node["area"]
	if(!from_area || !to_area)
		return list()

	var/turf/current = from_area.contents[1]
	var/turf/end = to_area.contents[1]
	if(!istype(current) || !istype(end) || current.z != end.z)
		return list()

	var/list/turfs = list()
	var/dir = get_dir(current, end)
	while(current && current != end)
		turfs += current
		current = get_step(current, dir)
	turfs += end
	return turfs

/datum/shuttle/elevator_platform/proc/find_stop_off_maintenance(from_name)
	for(var/stop_name in SSshuttle.elevator_network)
		var/list/node = SSshuttle.elevator_network[stop_name]
		if(node["area"]:z != 4 && !node["occupied_by"] && stop_name != from_name)
			return stop_name
	return null

/datum/shuttle/elevator_platform/proc/raise_railings()
	// TODO: close poddoors / barriers with railing_id
	// for(var/obj/structure/machinery/door/poddoor/P in GLOB.machines)
	// 	if(P.id == railing_id)
	// 		P.close()

/datum/shuttle/elevator_platform/proc/lower_railings()
	// TODO: open the same doors
	// for(var/obj/structure/machinery/door/poddoor/P in GLOB.machines)
	// 	if(P.id == railing_id)
	// 		P.open()

/datum/shuttle/elevator_platform/proc/emergency_stop()
	notify_controllers()
	emergency_stopped = TRUE
	// Finish current segment then halt; maybe open railings
