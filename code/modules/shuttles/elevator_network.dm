/obj/structure/elevator_controller
	name = "elevator controller"
	desc = "A control panel for the freight elevators."
	icon = 'icons/obj/structures/elevator.dmi'
	icon_state = "control"
	density = FALSE
	anchored = TRUE
	pixel_y = 28
	var/datum/elevator_platform/linked_platform

/obj/structure/elevator_controller/Initialize(mapload, ...)
	. = ..()
	SSshuttle.elevator_controllers += src
	//TODO: make this less snowflakey
	if(get_area_name(src) == "Supply Elevator")
		linked_platform == SSshuttle.req_elevator
	else if(get_area_name(src) == "Secondary Elevator")
		linked_platform == SSshuttle.general_elevator

/obj/structure/elevator_controller/Destroy()
	SSshuttle.elevator_controllers -= src
	return ..()

/obj/structure/elevator_controller/attack_hand(mob/user)
	if(!linked_platform)
		to_chat(user, SPAN_WARNING("This controller is not linked."))
		return
	tgui_interact(user)

/obj/structure/elevator_controller/update_icon()
	icon_state = linked_platform?.moving ? "control_use" : "control"

/obj/structure/elevator_controller/tgui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ElevatorControl", name)
		ui.open()

/obj/structure/elevator_controller/ui_data(mob/user)
	var/list/data = list()
	var/datum/elevator_platform/plat = linked_platform
	data["my_id"] = plat.id
	data["moving"] = plat.moving
	data["current_stop"] = plat.current_stop?.id
	data["emergency_stopped"] = plat.emergency_stopped

	// All stops for the diagram
	var/list/stops = list()
	for(var/obj/effect/landmark/supply_elevator/multilevel/stop in SSshuttle.elevator_stops)
		stops += list(list(
			"id" = stop.id,
			"name" = stop.display_name,
			"x" = stop.x,
			"y" = stop.y,
			"z" = stop.z,
			"occupied_by" = stop.occupied_by,
			"req_exclusive" = stop.req_exclusive,
			"above" = stop.above?.id,
			"below" = stop.below?.id,
			"horizontal" = stop.horizontal.Copy()   // list of ids
		))
	data["stops"] = stops

	// Live positions of both elevators
	data["general_pos"] = SSshuttle.general_elevator?.current_stop?.id
	data["req_pos"] = SSshuttle.req_elevator?.current_stop?.id

	return data

/obj/structure/elevator_controller/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/datum/elevator_platform/plat = linked_platform
	switch(action)
		if("select_destination")
			var/id = params["id"]
			var/obj/effect/landmark/supply_elevator/multilevel/dest = SSshuttle.get_elevator_stop_by_id(id)
			if(dest)
				plat.request_move(dest, usr)
			return TRUE
		if("emergency_stop")
			plat.emergency_stop()
			return TRUE
		if("preview_path")
			// Optional: return path data for hover preview
			var/id = params["id"]
			var/obj/effect/landmark/supply_elevator/multilevel/dest = SSshuttle.get_elevator_stop_by_id(id)
			if(!dest)
				return
			var/list/my_path = plat.calculate_path(plat.current_stop, dest)
			var/list/escape_path
			if(plat.id == ELEVATOR_REQUISITIONS)
				escape_path = SSshuttle.general_elevator?.calculate_escape_path(
					SSshuttle.general_elevator, my_path, dest
				)
			return list(
				"my_path" = my_path?.Copy(),
				"escape_path" = escape_path?.Copy()
			)


////////////////// ELEVATOR PLATFORM //////////////////


/datum/elevator_platform
	var/id = ELEVATOR_GENERAL
	var/obj/effect/landmark/supply_elevator/multilevel/current_stop
	var/obj/effect/landmark/supply_elevator/multilevel/target_stop
	var/list/path = list()
	var/moving = FALSE
	var/emergency_stopped = FALSE

	// Visual / shuttle bits
	var/area/platform_area
	var/obj/effect/elevator/animation_overlay/elevator_animation
	var/list/obj/effect/elevator/corner_effects = list()
	var/railing_id
	var/gear_id

/datum/elevator_platform/New(id)
	src.id = id
	// Link to the platform area, create animation overlay, etc.

/datum/elevator_platform/proc/request_move(obj/effect/landmark/supply_elevator/multilevel/destination, mob/user)
	notify_controllers()
	if(moving)
		return FALSE
	if(!can_go_to(destination))
		to_chat(user, SPAN_WARNING("Cannot travel to that stop."))
		return FALSE

	var/list/desired_path = calculate_path(current_stop, destination)
	if(!desired_path)
		return FALSE

	// Precedence: if we are Requisitions, force General to clear the path
	if(id == ELEVATOR_REQUISITIONS)
		var/datum/elevator_platform/general = SSshuttle.general_elevator
		if(general && path_intersects(desired_path, general))
			var/escape = calculate_escape_path(general, desired_path, destination)
			if(escape)
				general.execute_path(escape)
			else
				to_chat(user, SPAN_WARNING("General elevator cannot clear the path."))
				return FALSE

	execute_path(desired_path)
	return TRUE

/datum/elevator_platform/proc/can_go_to(obj/effect/landmark/supply_elevator/multilevel/dest)
	if(dest.occupied_by && dest.occupied_by != id)
		return FALSE
	if(id == ELEVATOR_GENERAL)
		if(dest.req_exclusive)	// Cannot pass or occupy a stop currently held by Requisitions
			return FALSE		// (checked more thoroughly in path calculation)
	return TRUE

// If the elevator moving has precedence over any elevators in its path, those need to escape out of the way
/datum/elevator_platform/proc/calculate_escape_path(datum/elevator_platform/blocker, list/my_path, obj/effect/landmark/supply_elevator/multilevel/my_dest)
	var/obj/effect/landmark/supply_elevator/multilevel/escape_target

	if(my_dest.z != 2 && my_dest.z != 6)	// Should probably make this generic and not hardcoded
		escape_target = find_stop_beyond(my_dest, blocker.current_stop)
	else
		// Force off the horizontal track / past Z=4
		escape_target = find_stop_off_maintenance(blocker.current_stop)

	if(!escape_target)
		return null
	return calculate_path(blocker.current_stop, escape_target)

/datum/elevator_platform/proc/do_vertical_move(obj/effect/landmark/supply_elevator/multilevel/from, obj/effect/landmark/supply_elevator/multilevel/towards)
	moving = TRUE
	raise_railings()

	// Attach current platform contents to animation overlay (modern plane/emissive handling)
	elevator_animation.vis_contents = get_platform_turfs()

	// Animate overlay (pixel offsets based on direction and Z difference)
	animate(elevator_animation, pixel_y = (towards.z - from.z) * 32, time = ELEVATOR_TRANSIT_DURATION)

	// Move the actual area / contents to the destination Z
	move_platform_to(towards)

	// Cleanup
	elevator_animation.vis_contents.Cut()
	lower_railings()
	update_occupancy(from, towards)
	moving = FALSE

/datum/elevator_platform/proc/do_horizontal_move(obj/effect/landmark/supply_elevator/multilevel/from, obj/effect/landmark/supply_elevator/multilevel/towards)
	if(from.z != 4 || towards.z != 4)
		return
	moving = TRUE
	raise_railings()

	// Move the platform area (or a dedicated movable platform object) step-by-step
	// along the track between the two landmarks.
	// Contents stay on the moving area and animate smoothly.
	var/list/turfs = get_path_turfs(from, towards)
	for(var/turf/T in turfs)
		// Move platform to T (forceMove contents or shuttle-style move)
		sleep(1)   // or use a proper movement loop with the existing shuttle move timing

	update_occupancy(from, towards)
	lower_railings()
	moving = FALSE

/datum/elevator_platform/proc/execute_path(list/path_landmarks)
	path = path_landmarks.Copy()
	INVOKE_ASYNC(src, PROC_REF(follow_path))

/datum/elevator_platform/proc/follow_path()
	while(path.len && !emergency_stopped)
		var/obj/effect/landmark/supply_elevator/multilevel/next = path[1]
		path.Cut(1, 2)

		if(current_stop.z == next.z)
			do_horizontal_move(current_stop, next)
		else
			do_vertical_move(current_stop, next)

		current_stop = next
		notify_controllers()

	path.Cut()
	moving = FALSE
	notify_controllers()

/datum/elevator_platform/proc/update_occupancy(obj/effect/landmark/supply_elevator/multilevel/from, obj/effect/landmark/supply_elevator/multilevel/towards)
	if(from)
		from.occupied_by = null
	if(towards)
		towards.occupied_by = id
	current_stop = towards
	notify_controllers()

/datum/elevator_platform/proc/emergency_stop()
	notify_controllers()
	emergency_stopped = TRUE
	// Finish current segment then halt; maybe open railings

// ---------- Pathfinding ----------

/datum/elevator_platform/proc/calculate_path(obj/effect/landmark/supply_elevator/multilevel/start, obj/effect/landmark/supply_elevator/multilevel/end)
	if(!start || !end || start == end)
		return null

	var/list/queue = list(start)
	var/list/came_from = list()
	came_from[start] = null

	while(queue.len)
		var/obj/effect/landmark/supply_elevator/multilevel/current = queue[1]
		queue.Cut(1, 2)

		if(current == end)
			// Reconstruct path
			var/list/path = list()
			var/node = end
			while(node)
				path.Insert(1, node)
				node = came_from[node]
			return path

		for(var/obj/effect/landmark/supply_elevator/multilevel/neighbor in SSshuttle.get_neighbors(current))
			if(!(neighbor in came_from))
				// Basic occupancy / precedence filter
				if(id == ELEVATOR_GENERAL && neighbor.occupied_by == ELEVATOR_REQUISITIONS)
					continue
				came_from[neighbor] = current
				queue += neighbor
	return null

/datum/elevator_platform/proc/path_intersects(list/path, datum/elevator_platform/other)
	if(!other || !other.current_stop)
		return FALSE
	return (other.current_stop in path)

/datum/elevator_platform/proc/find_stop_beyond(obj/effect/landmark/supply_elevator/multilevel/dest, obj/effect/landmark/supply_elevator/multilevel/from)
	var/obj/effect/landmark/supply_elevator/multilevel/cursor = dest
	var/dir = (dest.z > from.z) ? "above" : "below"
	while(cursor)
		var/obj/effect/landmark/supply_elevator/multilevel/next = (dir == "above") ? cursor.above : cursor.below
		if(!next)
			return cursor
		if(!next.occupied_by)
			return next
		cursor = next
	return null

/datum/elevator_platform/proc/find_stop_off_maintenance(obj/effect/landmark/supply_elevator/multilevel/from)
	// Prefer any stop not on Z=4 that is free
	for(var/obj/effect/landmark/supply_elevator/multilevel/stop in SSshuttle.elevator_stops)
		if(stop.z != 4 && !stop.occupied_by && stop != from)
			return stop
	return null

// ---------- Movement helpers ----------

/datum/elevator_platform/proc/raise_railings()
	// TODO: close poddoors / barriers with railing_id
	// for(var/obj/structure/machinery/door/poddoor/P in GLOB.machines)
	// 	if(P.id == railing_id)
	// 		P.close()

/datum/elevator_platform/proc/lower_railings()
	// TODO: open the same doors
	// for(var/obj/structure/machinery/door/poddoor/P in GLOB.machines)
	// 	if(P.id == railing_id)
	// 		P.open()

// Return the turfs that belong to this elevator's platform area
/datum/elevator_platform/proc/get_platform_turfs()
	var/list/turfs = list()
	if(platform_area)
		for(var/turf/T in platform_area)
			turfs += T
	return turfs

/datum/elevator_platform/proc/move_platform_to(obj/effect/landmark/supply_elevator/multilevel/dest)
	// Minimal version: forceMove everything in the platform area to the destination turf's Z
	// (Replace with proper shuttle-area move or a dedicated movable platform later)
	var/turf/target = get_turf(dest)
	if(!target)
		return
	for(var/turf/T in get_platform_turfs())
		for(var/atom/movable/AM in T)
			AM.forceMove(target)
		// Optionally change the turf itself if you are using a movable floor

/datum/elevator_platform/proc/get_path_turfs(obj/effect/landmark/supply_elevator/multilevel/from, obj/effect/landmark/supply_elevator/multilevel/towards)
	// Straight-line turfs between two landmarks on the same Z (for horizontal movement)
	var/list/turfs = list()
	var/turf/current = get_turf(from)
	var/turf/end = get_turf(towards)
	if(!current || !end || current.z != end.z)
		return turfs

	var/dir = get_dir(current, end)
	while(current && current != end)
		turfs += current
		current = get_step(current, dir)
	turfs += end
	return turfs

/datum/elevator_platform/proc/notify_controllers()
	for(var/obj/structure/elevator_controller/C in SSshuttle.elevator_controllers)
		if(C.linked_platform == src || C.linked_platform == null) // update both if unlinked, or only matching
			SStgui.update_uis(C)
