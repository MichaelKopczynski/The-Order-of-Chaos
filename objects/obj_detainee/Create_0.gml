// Inherit the parent event
event_inherited();

image_speed = 0.25

if obj_controller.day == 2 and obj_controller.night {
	visible = true	
} else {
	instance_destroy()	
}