// Inherit the parent event
event_inherited();
image_speed = 0.01

if obj_controller.night {
	sprite_index = spr_sid_sleep	
}







//yes sid is the controller for the room sue me 

if !obj_controller.night {
	layer_destroy(layer_get_id("Color"))
	layer_destroy(layer_get_id("Contrast"))
}