//lordjrim AREAS--------------------------------------//
// Fore = West  | Aft = East //
// Port = South | Starboard = North //
// Bow = Western|Stern = Eastern //(those are the front and back small sections)
// Naming convention is to start by port or starboard then put eitheir (bow,fore,midship,aft,stern)
/area/lordjrim
	icon = 'icons/turf/area_almayer.dmi'
	// ambience = list('sound/ambience/shipambience.ogg')
	icon_state = "lordjrim"
	ceiling = CEILING_METAL
	powernet_name = "lordjrim"
	sound_environment = SOUND_ENVIRONMENT_ROOM
	soundscape_interval = 30
	// soundscape_playlist = list('sound/effects/xylophone1.ogg', 'sound/effects/xylophone2.ogg', 'sound/effects/xylophone3.ogg')
	ambience_exterior = AMBIENCE_ALMAYER
	ceiling_muffle = FALSE
	flags_area = AREA_NOSECURECADES
	weather_enabled = FALSE

	///Whether this area is used for hijack evacuation progress
	var/hijack_evacuation_area = FALSE

	///The weight this area gives towards hijack evacuation progress
	var/hijack_evacuation_weight = 0

	///Whether this area is additive or multiplicative towards evacuation progress
	var/hijack_evacuation_type = EVACUATION_TYPE_NONE

/area/lordjrim/Initialize(mapload, ...)
	. = ..()

	if(hijack_evacuation_area)
		SShijack.progress_areas[src] = TRUE

/area/lordjrim/command
	minimap_color = MINIMAP_AREA_COMMAND

/area/lordjrim/command/cic
	name = "\improper Combat Information Center"
	icon_state = "cic"
	fake_zlevel = 4
	soundscape_playlist = SCAPE_PL_CIC
	soundscape_interval = 50
	flags_area = AREA_NOBURROW|AREA_NOSECURECADES

/area/lordjrim/command/cichallway
	name = "\improper Starboard Secure Command Hallway"
	icon_state = "airoom"
	fake_zlevel = 4

/area/lordjrim/command/cichallway/port
	name = "\improper Port Secure Command Hallway"

/area/lordjrim/command/cicconference
	name = "\improper CIC Conference Room"
	icon_state = "cic"
	fake_zlevel = 4

/area/lordjrim/command/airoom
	name = "\improper AI Core"
	icon_state = "airoom"
	fake_zlevel = 3
	soundscape_playlist = SCAPE_PL_ARES
	soundscape_interval = 120
	flags_area = AREA_NOBURROW|AREA_UNWEEDABLE|AREA_NOSECURECADES
	can_build_special = FALSE
	is_resin_allowed = FALSE
	resin_construction_allowed = FALSE

/area/lordjrim/command/securestorage
	name = "\improper Computer Lab Secure Storage"
	icon_state = "corporatespace"
	fake_zlevel = 2

/area/lordjrim/command/computerlab
	name = "\improper Computer Lab"
	icon_state = "ceroom"
	fake_zlevel = 2

/area/lordjrim/command/telecomms
	name = "\improper Upper Deck Telecommunications"
	icon_state = "tcomms"
	fake_zlevel = 5
	flags_area = AREA_NOBURROW|AREA_NOSECURECADES

/area/lordjrim/command/self_destruct
	name = "\improper Upper Deck Self-Destruct Core Room"
	icon_state = "selfdestruct"
	fake_zlevel = 1 // upperdeck
	flags_area = AREA_NOBURROW|AREA_NOSECURECADES

/area/lordjrim/command/corporateliaison
	name = "\improper Corporate Liaison Office"
	icon_state = "corporatespace"
	fake_zlevel = 2

/area/lordjrim/command/combat_correspondent
	name = "\improper Upper Deck Combat Correspondent Office"
	icon_state = "selfdestruct"
	fake_zlevel = 2

// engineering

/area/lordjrim/engineering
	minimap_color = MINIMAP_AREA_ENGI

// lower deck

/area/lordjrim/engineering/lower
	name = "\improper Lower Deck Engineering"
	icon_state = "lowerengineering"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/engineering/lower/engine_monitoring//this is not used  so could be remove?
	name = "\improper Lower Deck Engine Reactor Monitoring"
	icon_state = "lowermonitoring"

/area/lordjrim/engineering/lower/workshop
	name = "\improper Lower Deck Engineering Workshop"
	icon_state = "workshop"

/area/lordjrim/engineering/lower/workshop/hangar
	name = "\improper Ordnance Workshop"

/area/lordjrim/engineering/lower/engine_core
	name = "\improper Engine Reactor Core Room"
	icon_state = "coreroom"
	soundscape_playlist = SCAPE_PL_ENG
	soundscape_interval = 15
	hijack_evacuation_area = TRUE
	hijack_evacuation_weight = 0.2
	hijack_evacuation_type = EVACUATION_TYPE_ADDITIVE

// upper deck

/area/lordjrim/engineering/upper_engineering
	name = "\improper Upper Deck Engineering"
	icon_state = "upperengineering"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/engineering/upper_engineering/starboard
	name = "\improper Upper Deck Starboard Engineering"

/area/lordjrim/engineering/upper_engineering/port
	name = "\improper Upper Deck Port Engineering"

/area/lordjrim/engineering/upper_engineering/notunnel
	flags_area = AREA_NOBURROW|AREA_NOSECURECADES
	requires_power = FALSE

/area/lordjrim/engineering/ce_room
	name = "\improper Upper Deck Chief Engineer Office"
	icon_state = "ceroom"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/engineering/starboard_atmos
	name = "\improper Upper Deck Starboard Atmospherics"
	icon_state = "starboardatmos"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/command/intel_bunks
	name = "\improper Upper Deck Intel Officer's Bunks"
	icon_state = "blue"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/engineering/laundry
	name = "\improper Upper Deck Laundry Room"
	icon_state = "laundry"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/shipboard
	minimap_color = MINIMAP_AREA_SEC

/area/lordjrim/shipboard/navigation
	name = "\improper Astronavigational Deck"
	icon_state = "astronavigation"
	fake_zlevel = 2 // lowerdeck
	hijack_evacuation_area = TRUE
	hijack_evacuation_weight = 1.1
	hijack_evacuation_type = EVACUATION_TYPE_MULTIPLICATIVE

/area/lordjrim/shipboard/panic
	name = "\improper Hangar Panic Room"
	icon_state = "brig"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/shipboard/starboard_missiles
	name = "\improper Upper Deck Starboard Missile Tubes"
	icon_state = "starboardmissile"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/shipboard/port_missiles
	name = "\improper Upper Deck Port Missile Tubes"
	icon_state = "portmissile"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/shipboard/weapon_room
	name = "\improper Lower Deck Weapon Control"
	icon_state = "weaponroom"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/shipboard/weapon_room/notunnel
	flags_area = AREA_NOBURROW|AREA_NOSECURECADES
	requires_power = FALSE

/area/lordjrim/shipboard/starboard_point_defense
	name = "\improper Lower Deck Starboard Point Defense"
	icon_state = "starboardpd"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/shipboard/port_point_defense
	name = "\improper Lower Deck Port Point Defense"
	icon_state = "portpd"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/shipboard/stern_point_defense
	name = "\improper Lower Deck Stern Point Defense"
	icon_state = "portpd"
	fake_zlevel = 2 // lowerdeck

// brig

/area/lordjrim/shipboard/brig
	name = "\improper Brig"
	icon_state = "brig"
	fake_zlevel = 1 //upperdeck

/area/lordjrim/shipboard/brig/lobby
	name = "\improper Brig Lobby"

/area/lordjrim/shipboard/brig/armory
	name = "\improper Brig Armory"

/area/lordjrim/shipboard/brig/starboard_hallway
	name = "\improper Brig Starboard Hallway"

/area/lordjrim/shipboard/brig/perma
	name = "\improper Brig Perma Cells"

/area/lordjrim/shipboard/brig/cryo
	name = "\improper Brig Cryo Pods"

/area/lordjrim/shipboard/brig/medical
	name = "\improper Brig Medical"

/area/lordjrim/shipboard/brig/interrogation
	name = "\improper Brig Interrogation Room"

/area/lordjrim/shipboard/brig/visitation
	name = "\improper Brig Visitation"

/area/lordjrim/shipboard/brig/visitation_waiting
	name = "\improper Brig Visitation Waiting Room"

/area/lordjrim/shipboard/brig/yard
	name = "\improper Brig Yard"

/area/lordjrim/shipboard/brig/general_equipment
	name = "\improper Brig General Equipment"

/area/lordjrim/shipboard/brig/evidence_storage
	name = "\improper Brig Evidence Storage"

/area/lordjrim/shipboard/brig/lower
	name = "\improper Brig Lower Level"

/area/lordjrim/shipboard/brig/execution
	name = "\improper Brig Execution Room"

/area/lordjrim/shipboard/brig/execution_storage
	name = "\improper Brig Execution Storage"

/area/lordjrim/shipboard/brig/cic_hallway
	name = "\improper Brig CiC Hallway"

/area/lordjrim/shipboard/brig/dress
	name = "\improper CIC Dress Uniform Room"

/area/lordjrim/shipboard/brig/processing
	name = "\improper Brig Processing and Holding"

/area/lordjrim/shipboard/brig/cells
	name = "\improper Brig Cells"
	icon_state = "brigcells"

/area/lordjrim/shipboard/brig/chief_mp_office
	name = "\improper Brig Chief MP Office"
	icon_state = "chiefmpoffice"

/area/lordjrim/shipboard/brig/warden_office
	name = "\improper Brig Warden Office"
	icon_state = "chiefmpoffice"

/area/lordjrim/shipboard/sea_office
	name = "\improper Lower Deck Senior Enlisted Advisor Office"
	icon_state = "chiefmpoffice"
	fake_zlevel = 1

/area/lordjrim/shipboard/firing_range_north
	name = "\improper Starboard Firing Range"
	icon_state = "firingrange"
	fake_zlevel = 1

/area/lordjrim/shipboard/firing_range_south
	name = "\improper Port Firing Range"
	icon_state = "firingrange"
	fake_zlevel = 1

/area/lordjrim/hallways/hangar
	name = "\improper Combat Hangar"
	icon_state = "hangar"
	fake_zlevel = 5
	soundscape_playlist = SCAPE_PL_HANGAR
	soundscape_interval = 50

/area/lordjrim/hallways/hangar/fore
	name = "\improper Fore Hangar"


/area/lordjrim/hallways/upper
	fake_zlevel = 1 // upperdeck

/area/lordjrim/hallways/upper/starboard_aft_hallway
	name = "\improper Upper Deck Aft Hallway"
	icon_state = "aft"

/area/lordjrim/hallways/upper/port_aft_hallway

/area/lordjrim/hallways/upper/midship_starboard_hallway
	name = "\improper Upper Deck Midship Hallway"
	icon_state = "stern"

/area/lordjrim/hallways/upper/midship_port_hallway

/area/lordjrim/hallways/upper/starboard_fore_hallway
	name = "\improper Upper Deck Fore Hallway"
	icon_state = "stern"

/area/lordjrim/hallways/upper/port_fore_hallway

/area/lordjrim/hallways/upper/firing_range_hallway
	name = "\improper Firing Range Hallway"

/area/lordjrim/hallways/upper/preperations_storage
	icon_state = "req"
	name = "\improper Preperations Storage"


/area/lordjrim/hallways/lower
	fake_zlevel = 4

/area/lordjrim/hallways/lower/vehiclehangar
	name = "\improper Lower Deck Vehicle Storage"
	icon_state = "exoarmor"

/area/lordjrim/hallways/lower/repair_bay
	name = "\improper Lower Deck Deployment Workshop"
	icon_state = "dropshiprepair"

/area/lordjrim/hallways/lower/starboard_umbilical
	name = "\improper Lower Deck Starboard Umbilical Hallway"
	icon_state = "starboardumbilical"

/area/lordjrim/hallways/lower/port_umbilical
	name = "\improper Lower Deck Port Umbilical Hallway"
	icon_state = "portumbilical"


/area/lordjrim/hallways/mid/port_fore_hallway
	name = "\improper Midships Port-Fore Hallway"
	icon_state = "port"

/area/lordjrim/hallways/mid/port_midship_hallway
	name = "\improper Midships Port-Midship Hallway"
	icon_state = "port"

/area/lordjrim/hallways/mid/port_aft_hallway
	name = "\improper Midships Port-Aft Hallway"
	icon_state = "port"

/area/lordjrim/hallways/mid/starboard_fore_hallway
	name = "\improper Midships Starboard-Fore Hallway"
	icon_state = "starboard"

/area/lordjrim/hallways/mid/starboard_midship_hallway
	name = "\improper Midships Starboard-Midship Hallway"
	icon_state = "starboard"

/area/lordjrim/hallways/mid/starboard_aft_hallway
	name = "\improper Midships Starboard-Aft Hallway"
	icon_state = "starboard"


//area that are used for transition between decks.
/area/lordjrim/stair_well
	name = "\improper Stairs"
	icon_state = "stairs_lowerdeck"
	resin_construction_allowed = FALSE
	fake_zlevel = 4 // lowerdeck

/area/lordjrim/stair_well/hangar
	name = "\improper Hangar Stairs"

/area/lordjrim/stair_well/hangar/fore_starboard
	name = "\improper Hangar Deck Starboard Fore Stairs"

/area/lordjrim/stair_well/hangar/fore_port
	name = "\improper Hangar Deck Port Fore Stairs"

/area/lordjrim/stair_well/hangar/aft_starboard
	name = "\improper Hangar Deck Starboard Aft Stairs"

/area/lordjrim/stair_well/hangar/aft_port
	name = "\improper Hangar Deck Port Aft Stairs"

/area/lordjrim/stair_well/lower
	name = "\improper Lower Deck Stairs"
	icon_state = "stairs_lowerdeck"
	fake_zlevel = 3 // lowerdeck

/area/lordjrim/stair_well/lower/fore_starboard
	name = "\improper Lower Deck Starboard Fore Stairs"

/area/lordjrim/stair_well/lower/fore_port
	name = "\improper Lower Deck Port Fore Stairs"

/area/lordjrim/stair_well/lower/aft_starboard
	name = "\improper Lower Deck Starboard Aft Stairs"

/area/lordjrim/stair_well/lower/aft_port
	name = "\improper Lower Deck Port Aft Stairs"

/area/lordjrim/stair_well/mid
	name = "\improper Mid Deck Stairs"
	icon_state = "stairs_upperdeck"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/stair_well/mid/fore_starboard
	name = "\improper Mid Deck Starboard Fore Stairs"

/area/lordjrim/stair_well/mid/fore_port
	name = "\improper Mid Deck Port Fore Stairs"

/area/lordjrim/stair_well/mid/mid_starboard
	name = "\improper Mid Deck Starboard Midships Stairs"

/area/lordjrim/stair_well/mid/mid_port
	name = "\improper Mid Deck Port Midships Stairs"

/area/lordjrim/stair_well/mid/aft_starboard
	name = "\improper Mid Deck Starboard Aft Stairs"

/area/lordjrim/stair_well/mid/aft_port
	name = "\improper Mid Deck Port Aft Stairs"

/area/lordjrim/stair_well/mid/prep_starboard
	name = "\improper Mid Deck Starboard Preperations Stairs"

/area/lordjrim/stair_well/mid/prep_port
	name = "\improper Mid Deck Port Preperations Stairs"


/area/lordjrim/stair_clone/upper
	name = "\improper Upper Deck Stairs"
	icon_state = "stairs_upperdeck"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/stair_well/upper/fore_starboard
	name = "\improper Upper Deck Starboard Fore Stairs"

/area/lordjrim/stair_well/upper/fore_port
	name = "\improper Upper Deck Port Fore Stairs"

/area/lordjrim/stair_well/upper/aft_starboard
	name = "\improper Upper Deck Starboard Aft Stairs"

/area/lordjrim/stair_well/upper/aft_port
	name = "\improper Upper Deck Port Aft Stairs"


// maintenance areas

/area/lordjrim/maint

//lower maintenance areas

/area/lordjrim/maint/lower
	name = "\improper Lower Deck Maintenance"
	icon_state = "lowerhull"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/maint/lower/constr
	name = "\improper Lower Deck Construction Site"

/area/lordjrim/maint/lower/s_bow
	name = "\improper Lower Deck Starboard-Bow Maintenance"

/area/lordjrim/maint/lower/cryo_cells
	name = "\improper Lower Deck Cryo Cells Maintenance"

// Upper maintainance areas
/area/lordjrim/maint/upper
	name = "\improper Upper Deck Maintenance"
	icon_state = "upperhull"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/maint/upper/mess
	name = "\improper Upper Deck Mess Maintenance"

/area/lordjrim/maint/upper/u_m_p
	name = "\improper Upper Deck Port-Midship Maintenance"

/area/lordjrim/maint/upper/u_m_s
	name = "\improper Upper Deck Starboard-Midship Maintenance"

/area/lordjrim/maint/upper/u_f_p
	name = "\improper Upper Deck Port-Fore Maintenance"

/area/lordjrim/maint/upper/u_f_s
	name = "\improper Upper Deck Starboard-Fore Maintenance"

/area/lordjrim/maint/upper/u_a_p
	name = "\improper Upper Deck Port-Aft Maintenance"

/area/lordjrim/maint/upper/u_a_s
	name = "\improper Upper Deck Starboard-Aft Maintenance"

// hull areas
/area/lordjrim/maint/hull

// lower deck hull areas
/area/lordjrim/maint/hull/lower
	name = "\improper Lower Deck Hull"
	icon_state = "lowerhull"
	fake_zlevel = 2 // lowerdeck
// stairs.

/area/lordjrim/maint/hull/lower/stairs
	name = "\improper Lower Deck Stairs Hull"

/area/lordjrim/maint/hull/lower/stern
	name = "\improper Lower Deck Stern Hull"

/area/lordjrim/maint/hull/lower/p_bow
	name = "\improper Lower Deck Port-Bow Hull"

/area/lordjrim/maint/hull/lower/lower_astronav
	name = "\improper Lower Deck Weapons Control Maintenance"

/area/lordjrim/maint/hull/lower/s_bow
	name = "\improper Lower Deck Starboard-Bow Hull"

/area/lordjrim/maint/hull/lower/l_f_s
	name = "\improper Lower Deck Starboard-Fore Hull"

/area/lordjrim/maint/hull/lower/l_m_s
	name = "\improper Lower Deck Starboard-Midship Hull"

/area/lordjrim/maint/hull/lower/l_a_s
	name = "\improper Lower Deck Starboard-Aft Hull"

/area/lordjrim/maint/hull/lower/l_f_p
	name = "\improper Lower Deck Port-Fore Hull"

/area/lordjrim/maint/hull/lower/l_m_p
	name = "\improper Lower Deck Port-Midship Hull"

/area/lordjrim/maint/hull/lower/l_a_p
	name = "\improper Lower Deck Port-Aft Hull"

// upper deck hull areas

/area/lordjrim/maint/hull/upper
	name = "\improper Upper Deck Hull"
	icon_state = "upperhull"
	fake_zlevel = 1 // upperdeck

// Stairs.
/area/lordjrim/maint/hull/upper/stairs
	name = "\improper Upper Deck Stairs Hull"

/area/lordjrim/maint/hull/upper/p_bow
	name = "\improper Upper Deck Port-Bow Hull"

/area/lordjrim/maint/hull/upper/s_bow
	name = "\improper Upper Deck Starboard-Bow Hull"

/area/lordjrim/maint/hull/upper/p_stern
	name = "\improper Upper Deck Port-Stern Hull"

/area/lordjrim/maint/hull/upper/s_stern
	name = "\improper Upper Deck Starboard-Stern Hull"

/area/lordjrim/maint/hull/upper/u_f_s
	name = "\improper Upper Deck Starboard-Fore Hull"

/area/lordjrim/maint/hull/upper/u_m_s
	name = "\improper Upper Deck Starboard-Midship Hull"

/area/lordjrim/maint/hull/upper/u_a_s
	name = "\improper Upper Deck Starboard-Aft Hull"

/area/lordjrim/maint/hull/upper/u_f_p
	name = "\improper Upper Deck Port-Fore Hull"

/area/lordjrim/maint/hull/upper/u_m_p
	name = "\improper Upper Deck Port-Midship Hull"

/area/lordjrim/maint/hull/upper/u_a_p
	name = "\improper Upper Deck Port-Aft Hull"

/area/lordjrim/living
	minimap_color = MINIMAP_AREA_COLONY

/area/lordjrim/living/tankerbunks
	name = "\improper Lower Deck Vehicle Crew Bunks"
	icon_state = "livingspace"
	fake_zlevel = 2

/area/lordjrim/living/cryo_cells
	name = "\improper Cryodorms"
	icon_state = "cryo"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/living/briefing
	name = "\improper Briefing Area"
	icon_state = "briefing"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/living/briefing/offices
	name = "\improper Briefing Offices"

/area/lordjrim/living/port_emb
	name = "\improper Lower Deck Port Extended Mission Bunks"
	icon_state = "portemb"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/living/starboard_emb
	name = "\improper Lower Deck Starboard Extended Mission Bunks"
	icon_state = "starboardemb"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/living/port_garden
	name = "\improper Port Garden"
	icon_state = "portemb"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/starboard_garden
	name = "\improper Starboard Garden"
	icon_state = "starboardemb"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/basketball
	name = "\improper Basketball Court"
	icon_state = "basketball"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/grunt_rnr
	name = "\improper Mess Hall Kitchen"
	icon_state = "gruntrnr"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/kitchen_hydroponics
	name = "\improper Mess Hall Kitchen Hydroponics"
	icon_state = "gruntrnr"
	fake_zlevel = 2 // upperdeck

/area/lordjrim/living/mess
	name = "\improper Mess Hall"
	icon_state = "gruntrnr"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/cryo_showers
	name = "\improper Cryo Showers"
	icon_state = "gruntrnr"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/officer_rnr
	name = "\improper Upper Deck Officer's Lounge"
	icon_state = "officerrnr"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/officer_study
	name = "\improper Upper Deck Officer's Study"
	icon_state = "officerstudy"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/auxiliary_officer_office
	name = "\improper Upper Deck Auxiliary Support Officer office"
	icon_state = "livingspace"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/intel
	name = "\improper Intelligence Officer's Bunks"
	icon_state = "livingspace"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/cafeteria_port
	name = "\improper Cafeteria Port"
	icon_state = "food"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/living/cafeteria_starboard
	name = "\improper Cafeteria Starboard"
	icon_state = "food"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/living/gym
	name = "\improper Lower Deck Gym"
	icon_state = "officerrnr"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/living/cafeteria_officer
	name = "\improper Upper Deck Officer Cafeteria"
	icon_state = "food"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/offices
	name = "\improper Lower Deck Conference Office"
	icon_state = "briefing"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/living/offices/cryo
	name = "\improper Support Crew Cryogenics Bay"
	icon_state = "cryo"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/living/offices/flight
	name = "\improper Flight Office"

/area/lordjrim/living/captain_mess
	name = "\improper Captain's Mess"
	icon_state = "briefing"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/pilotbunks
	name = "\improper Pilot's Bunks"
	icon_state = "livingspace"
	fake_zlevel = 1

/area/lordjrim/living/bridgebunks
	name = "\improper Staff Officer Bunks"
	icon_state = "livingspace"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/commandbunks
	name = "\improper Commanding Officer's Bunk"
	icon_state = "livingspace"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/synthcloset
	name = "\improper Upper Deck Synthetic Storage Closet"
	icon_state = "livingspace"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/numbertwobunks
	name = "\improper Executive Officer's Bunk"
	icon_state = "livingspace"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/living/chapel
	name = "\improper lordjrim Chapel"
	icon_state = "officerrnr"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/medical
	minimap_color = MINIMAP_AREA_MEDBAY

/area/lordjrim/medical/lower_medical_lobby
	name = "\improper Medical Lower Lobby"
	icon_state = "medical"
	fake_zlevel = 2 // lowerdeck
	soundscape_playlist = SCAPE_PL_ELEVATOR_MUSIC
	soundscape_interval = 120

/area/lordjrim/medical/upper_medical
	name = "\improper Medical Upper"
	icon_state = "medical"
	fake_zlevel = 1 // upperdeck
	soundscape_playlist = SCAPE_PL_ELEVATOR_MUSIC
	soundscape_interval = 120

/area/lordjrim/medical/morgue
	name = "\improper Morgue"
	icon_state = "operating"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/medical/operating_room_one
	name = "\improper Medical Operating Room 1"
	icon_state = "operating"
	fake_zlevel = 2 // lowerdeck
	soundscape_playlist = SCAPE_PL_ELEVATOR_MUSIC
	soundscape_interval = 120

/area/lordjrim/medical/operating_room_two
	name = "\improper Medical Operating Room 2"
	icon_state = "operating"
	fake_zlevel = 2 // lowerdeck
	soundscape_playlist = SCAPE_PL_ELEVATOR_MUSIC
	soundscape_interval = 120

/area/lordjrim/medical/operating_room_three
	name = "\improper Medical Operating Room 3"
	icon_state = "operating"
	fake_zlevel = 2 // lowerdeck
	soundscape_playlist = SCAPE_PL_ELEVATOR_MUSIC
	soundscape_interval = 120

/area/lordjrim/medical/operating_room_four
	name = "\improper Medical Operating Room 4"
	icon_state = "operating"
	fake_zlevel = 2 // lowerdeck
	soundscape_playlist = SCAPE_PL_ELEVATOR_MUSIC
	soundscape_interval = 120

/area/lordjrim/medical/medical_science
	name = "\improper Medical Research laboratories"
	icon_state = "science"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/medical/hydroponics
	name = "\improper Medical Research hydroponics"
	icon_state = "science"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/medical/containment
	name = "\improper Medical Research containment"
	icon_state = "science"

/area/lordjrim/medical/containment/cell
	name = "\improper Medical Research containment cells"
	icon_state = "science"
	flags_area = AREA_AVOID_BIOSCAN|AREA_NOBURROW|AREA_CONTAINMENT|AREA_NOSECURECADES

/area/lordjrim/medical/containment/cell/cl
	name = "\improper Storage Room"

/area/lordjrim/medical/chemistry
	name = "\improper Medical Chemical laboratory"
	icon_state = "chemistry"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/medical/lockerroom
	name = "\improper Medical Locker Room"
	icon_state = "science"
	fake_zlevel = 2 // lowerdeck

/area/lordjrim/medical/cryo_tubes
	name = "\improper Medical Cryogenics Tubes"
	icon_state = "medical"
	fake_zlevel = 2 // lowerdeck
	soundscape_playlist = SCAPE_PL_ELEVATOR_MUSIC
	soundscape_interval = 120

/area/lordjrim/medical/lower_medical_medbay
	name = "\improper Medical Lower Medbay"
	icon_state = "medical"
	fake_zlevel = 2 // upperdeck
	soundscape_playlist = SCAPE_PL_ELEVATOR_MUSIC
	soundscape_interval = 120

/area/lordjrim/squads/alpha
	name = "\improper Squad Alpha Preparation"
	icon_state = "alpha"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/squads/bravo
	name = "\improper Squad Bravo Preparation"
	icon_state = "bravo"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/squads/charlie
	name = "\improper Squad Charlie Preparation"
	icon_state = "charlie"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/squads/delta
	name = "\improper Squad Delta Preparation"
	icon_state = "delta"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/squads/alpha_bravo_shared
	name = "\improper Alpha Bravo Equipment Preparation"
	icon_state = "ab_shared"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/squads/charlie_delta_shared
	name = "\improper Charlie Delta Equipment Preparation"
	icon_state = "cd_shared"
	fake_zlevel = 1 // upperdeck

/area/lordjrim/squads/req
	name = "\improper Requisitions"
	icon_state = "req"
	fake_zlevel = 2 // middeck

/area/lordjrim/elevator
	name = "\improper Elevator Access"
	icon_state = "req"

/area/lordjrim/elevator/hangar
	fake_zlevel = 5 // hangar level
	name = "\improper Hangar Elevator Access"

/area/lordjrim/elevator/hangar/fore
	name = "\improper Combat Hangar Elevator Access"

/area/lordjrim/elevator/hangar/aft
	name = "\improper Fore Hangar Elevator Access"


/area/lordjrim/elevator/lower
	fake_zlevel = 4 // lower deck
	name = "\improper Lower Deck Elevator Access"

/area/lordjrim/elevator/lower/fore
	name = "\improper Lower Deck Fore Elevator Access"

/area/lordjrim/elevator/lower/aft
	name = "\improper Lower Deck Aft Elevator Access"


/area/lordjrim/elevator/maintlevel
	fake_zlevel = 3 // maint level
	name = "\improper Maintenance Deck Elevator Access"

/area/lordjrim/elevator/maintlevel/fore_transit
	name = "\improper Maintenance Deck Fore Elevator Transit"

/area/lordjrim/elevator/maintlevel/fore
	name = "\improper Maintenance Deck Fore Elevator Access"

/area/lordjrim/elevator/maintlevel/mid_transit
	name = "\improper Maintenance Deck Mid Elevator Transit"

/area/lordjrim/elevator/maintlevel/mid
	name = "\improper Maintenance Deck Mid Elevator Access"

/area/lordjrim/elevator/maintlevel/aft_transit
	name = "\improper Maintenance Deck Aft Elevator Transit"

/area/lordjrim/elevator/maintlevel/aft
	name = "\improper Maintenance Deck Aft Elevator Access"

/area/lordjrim/elevator/maintlevel/asrs
	name = "\improper Maintenance Deck ASRS Elevator Access"


/area/lordjrim/elevator/mid
	fake_zlevel = 2 // middeck level
	name = "\improper Mid Deck Elevator Access"

/area/lordjrim/elevator/mid/fore	//researcb
	name = "\improper Mid Deck Fore Elevator Access"

/area/lordjrim/elevator/mid/mid	//medical
	name = "\improper Mid Deck Mid Elevator Access"

/area/lordjrim/elevator/mid/aft	//upper engineering
	name = "\improper Mid Deck Aft Elevator Access"


/area/lordjrim/elevator/upper
	fake_zlevel = 1 // middeck level
	name = "\improper Upper Deck Elevator Access"

/area/lordjrim/elevator/upper/fore
	name = "\improper Upper Deck Fore Elevator Access"

/area/lordjrim/elevator/upper/mid
	name = "\improper Upper Deck Mid Elevator Access"

/area/lordjrim/elevator/upper/aft
	name = "\improper Upper Deck Aft Elevator Access"


/area/lordjrim/powered //for objects not intended to lose power
	name = "\improper Powered"
	icon_state = "selfdestruct"
	requires_power = 0

/area/lordjrim/powered/agent
	name = "\improper Unknown Area"
	icon_state = "selfdestruct"
	fake_zlevel = 2 // lowerdeck
	flags_area = AREA_AVOID_BIOSCAN|AREA_NOBURROW|AREA_NOSECURECADES

/area/lordjrim/engineering/airmix
	icon_state = "selfdestruct"
	requires_power = 0
	flags_area = AREA_NOBURROW|AREA_NOSECURECADES

/area/lordjrim/lifeboat_pumps
	name = "Lifeboat Fuel Pumps"
	icon_state = "lifeboat_pump"
	requires_power = 1
	fake_zlevel = 1
	hijack_evacuation_area = TRUE
	hijack_evacuation_weight = 0.1
	hijack_evacuation_type = EVACUATION_TYPE_ADDITIVE

/area/lordjrim/lifeboat_pumps/north1
	name = "Starboard-Fore Lifeboat Fuel Pump"

/area/lordjrim/lifeboat_pumps/north2
	name = "Starboard-Aft Lifeboat Fuel Pump"

/area/lordjrim/lifeboat_pumps/south1
	name = "Port-Fore Lifeboat Fuel Pump"

/area/lordjrim/lifeboat_pumps/south2
	name = "Port-Aft Lifeboat Fuel Pump"

/area/lordjrim/command/lifeboat
	name = "\improper Lifeboat Docking Port"
	icon_state = "selfdestruct"
	fake_zlevel = 1 // upperdeck

/area/space/lordjrim/lifeboat_dock
	name = "\improper Port Lifeboat Docking"
	icon_state = "lifeboat"
	fake_zlevel = 1 // upperdeck
	flags_area = AREA_NOBURROW|AREA_NOSECURECADES

/area/lordjrim/evacuation
	icon = 'icons/turf/areas.dmi'
	icon_state = "shuttle2"
	requires_power = 0
	flags_area = AREA_NOBURROW|AREA_NOSECURECADES

//Placeholder.
/area/lordjrim/evacuation/pod1
/area/lordjrim/evacuation/pod2
/area/lordjrim/evacuation/pod3
/area/lordjrim/evacuation/pod4
/area/lordjrim/evacuation/pod5
/area/lordjrim/evacuation/pod6
/area/lordjrim/evacuation/pod7
/area/lordjrim/evacuation/pod8
/area/lordjrim/evacuation/pod9
/area/lordjrim/evacuation/pod10
/area/lordjrim/evacuation/pod11
/area/lordjrim/evacuation/pod12
/area/lordjrim/evacuation/pod13
/area/lordjrim/evacuation/pod14
/area/lordjrim/evacuation/pod15
/area/lordjrim/evacuation/pod16
/area/lordjrim/evacuation/pod17
/area/lordjrim/evacuation/pod18

/area/lordjrim/evacuation/stranded

//Placeholder.
/area/lordjrim/evacuation/stranded/pod1
/area/lordjrim/evacuation/stranded/pod2
/area/lordjrim/evacuation/stranded/pod3
/area/lordjrim/evacuation/stranded/pod4
/area/lordjrim/evacuation/stranded/pod5
/area/lordjrim/evacuation/stranded/pod6
/area/lordjrim/evacuation/stranded/pod7
/area/lordjrim/evacuation/stranded/pod8
/area/lordjrim/evacuation/stranded/pod9
/area/lordjrim/evacuation/stranded/pod10
/area/lordjrim/evacuation/stranded/pod11
/area/lordjrim/evacuation/stranded/pod12
/area/lordjrim/evacuation/stranded/pod13
/area/lordjrim/evacuation/stranded/pod14
/area/lordjrim/evacuation/stranded/pod15
/area/lordjrim/evacuation/stranded/pod16
/area/lordjrim/evacuation/stranded/pod17
/area/lordjrim/evacuation/stranded/pod18

//Mid-Deck

/area/lordjrim/middeck
	name = "USS lordjrim - Middle Deck"
	allow_construction = FALSE
	icon_state = "lowerhull"

/area/lordjrim/middeck/hanger
	name = "Middle Deck - Hangerbay Catwalks"
	icon_state = "hangar"

/area/lordjrim/middeck/medical
	name = "Middle Deck - Medical Catwalks"
	icon_state = "medical"

/area/lordjrim/middeck/engineer
	name = "Middle Deck - Engineering Catwalks"
	icon_state = "workshop"

/area/lordjrim/middeck/req
	name = "Middle Deck - Requisition Catwalks"
	icon_state = "req"

/area/lordjrim/middeck/briefing
	name = "Middle Deck - Briefing Catwalks"
	icon_state = "briefing"

/area/lordjrim/middeck/maintenance
	name = "\improper Middle Deck Maintenance - Parent"

//Bow

/area/lordjrim/middeck/maintenance/bow
	name = "\improper Middle Deck Maintenance - Bow"

/area/lordjrim/middeck/maintenance/pb
	name = "\improper Middle Deck Maintenance - Port-Bow"

/area/lordjrim/middeck/maintenance/sb
	name = "\improper Middle Deck Maintenance - Starboard-Bow"

//Fore

/area/lordjrim/middeck/maintenance/amidship
	name = "\improper Middle Deck Maintenance - Amidship"

/area/lordjrim/middeck/maintenance/sf
	name = "\improper Middle Deck Maintenance - Starboard-Fore"

/area/lordjrim/middeck/maintenance/sp
	name = "\improper Middle Deck Maintenance - Port-Fore"

//Aft

/area/lordjrim/middeck/maintenance/aft
	name = "\improper Middle Deck Maintenance - Aft"

/area/lordjrim/middeck/maintenance/saft
	name = "\improper Middle Deck Maintenance - Starboard-Aft"

/area/lordjrim/middeck/maintenance/paft
	name = "\improper Middle Deck Maintenance - Port-Aft"

//Admin Lower Level

/area/lordjrim/underdeck
	name = "USS lordjrim - Under Deck"
	allow_construction = FALSE
	icon_state = "lowerhull"

/area/lordjrim/underdeck/hangar
	name = "USS lordjrim - Under Deck Hangar"
	icon_state = "hangar"

/area/lordjrim/underdeck/req
	name = "USS lordjrim - Under Deck Cargo"
	icon_state = "req"

/area/lordjrim/underdeck/vehicle
	name = "USS lordjrim - Under Deck Vehicle Bay"
	icon_state = "req"

/area/supply/lordjrim
	name = "Elevator Stop"
	icon_state = "shuttle3"

/area/supply/lordjrim/asrs
	name = "ASRS Elevator Stop"
	fake_zlevel = 1

/area/supply/lordjrim/general_elevator_start
	name = "General Elevator Stowage"
	fake_zlevel = 1

/area/supply/lordjrim/hangar
	name = "Hangar Elevator Stop"
	fake_zlevel = 2

/area/supply/lordjrim/vc
	name = "Vehicle Workshop Elevator Stop"
	fake_zlevel = 2

/area/supply/lordjrim/cic
	name = "CIC Elevator Stop"
	fake_zlevel = 3

/area/supply/lordjrim/brig
	name = "Brig Elevator Stop"
	fake_zlevel = 3

/area/supply/lordjrim/maintenace_corridor
	name = "ASRS Maintenace Corridor"
	fake_zlevel = 4

/area/supply/lordjrim/maintenace_corridor/engi
	name = "Engineering Maintenace Corridor"
	fake_zlevel = 4

/area/supply/lordjrim/maintenace_corridor/medbay
	name = "Medbay Maintenace Corridor"
	fake_zlevel = 4

/area/supply/lordjrim/maintenace_corridor/req
	name = "Requisitions Maintenace Corridor"
	fake_zlevel = 4

/area/supply/lordjrim/maintenace_corridor/research
	name = "Research Maintenace Corridor"
	fake_zlevel = 4

/area/supply/lordjrim/engi
	name = "Engineering Elevator Stop"
	fake_zlevel = 5

/area/supply/lordjrim/medbay
	name = "Medbay Elevator Stop"
	fake_zlevel = 5

/area/supply/lordjrim/req
	name = "Requisitions Elevator Stop"
	fake_zlevel = 5

/area/supply/lordjrim/research
	name = "Research Elevator Stop"
	fake_zlevel = 5

/area/supply/lordjrim/recreation
	name = "Recreation Elevator Stop"
	fake_zlevel = 6

/area/supply/lordjrim/messhall
	name = "Mess Hall Elevator Stop"
	fake_zlevel = 6
