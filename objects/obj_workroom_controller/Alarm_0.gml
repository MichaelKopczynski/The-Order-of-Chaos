//logic for the spawning 
if obj_controller.day == 1 {
	if completed >= 5 {
		obj_controller.night = true	
		obj_controller.workSuccess = true
		room_goto(rm_work)
	} else if failed >= 3 {
		obj_controller.night = true	
		obj_controller.workSuccess = false
		room_goto(rm_work)
	} else {
		skillcheck = instance_create_depth(0,0,0,obj_skill_check)
		skillcheck.width = random_range(0.2,0.3)
		skillcheck.line_speed = day1speed
	}
	
} else if obj_controller.day == 2 {
	if completed >= 5 {
		obj_controller.night = true	
		obj_controller.workSuccess = true
		room_goto(rm_work)
	} else if failed >= 3 {
		obj_controller.night = true	
		obj_controller.workSuccess = false
		room_goto(rm_work)
	} else {
		skillcheck = instance_create_depth(0,0,0,obj_skill_check)
		skillcheck.width = random_range(0.175,0.25)
		skillcheck.line_speed = day2speed
	}
	
} else if obj_controller.day == 3 {
	if completed >= 5 {
		obj_controller.night = true	
		obj_controller.workSuccess = true
		room_goto(rm_work)
	} else if failed >= 3 {
		obj_controller.night = true	
		obj_controller.workSuccess = false
		room_goto(rm_work)
	} else {
		skillcheck = instance_create_depth(0,0,0,obj_skill_check)
		skillcheck.width = random_range(0.15,0.20)
		skillcheck.line_speed = day3speed
	}
	
} else if obj_controller.day == 4 {
	if completed >= 5 {
		obj_controller.night = true	
		obj_controller.workSuccess = true
		room_goto(rm_work)
	} else if failed >= 3 {
		obj_controller.night = true	
		obj_controller.workSuccess = false
		room_goto(rm_work)
	} else {
		skillcheck = instance_create_depth(0,0,0,obj_skill_check)
		skillcheck.width = random_range(0.10,0.20)
		skillcheck.line_speed = day4speed
	}
	
} else if obj_controller.day == 5 {
	if completed >= 5 {
		obj_controller.night = true	
		obj_controller.workSuccess = true
		room_goto(rm_work)
	} else if failed >= 3 {
		obj_controller.night = true	
		obj_controller.workSuccess = false
		room_goto(rm_work)
	} else {
		skillcheck = instance_create_depth(0,0,0,obj_skill_check)
		skillcheck.width = random_range(0.8,0.15)
		skillcheck.line_speed = day5speed
	}
}
