// Inherit the parent event
event_inherited();
image_speed = 0.25

if obj_controller.day == 1 {
	sprite_index = spr_sid
} else if obj_controller.day == 2 {
	sprite_index = spr_sid_lying_down	
}

if obj_controller.night {
	sprite_index = spr_sid_sleep	
}







//yes sid is the controller for the room sue me 

if !obj_controller.night {
	layer_destroy(layer_get_id("Color"))
	layer_destroy(layer_get_id("Contrast"))
}