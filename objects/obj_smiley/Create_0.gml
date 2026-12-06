// Inherit the parent event
event_inherited();

if obj_controller.night {
	instance_destroy()	
}

alarm[1] = random_range(200,350)


skillCheckStarted = false
completed = 0
failed = 0