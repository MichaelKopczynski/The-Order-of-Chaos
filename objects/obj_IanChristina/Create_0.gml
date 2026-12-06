// Inherit the parent event
event_inherited();

if !obj_controller.night or !(obj_controller.day == 4) or !obj_controller.lucyLikes {
	instance_destroy()	
}

alarm[0] = random_range(200,350)