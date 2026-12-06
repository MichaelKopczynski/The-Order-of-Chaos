// Inherit the parent event
event_inherited();

if obj_controller.day == 1 or obj_controller.day == 2{
	if obj_controller.night {
		instance_destroy()	
	}
}

if obj_controller.day >= 4 and !obj_controller.lucyLikes { instance_destroy()}

if obj_controller.day == 4 and !obj_controller.night { instance_destroy() }
if obj_controller.day == 5 and obj_controller.night { instance_destroy() }
