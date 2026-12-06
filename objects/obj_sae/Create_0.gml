// Inherit the parent event
event_inherited();

if !obj_controller.night or obj_controller.day < 3 {
	instance_destroy()	
}

alarm[0] = random_range(200,350)