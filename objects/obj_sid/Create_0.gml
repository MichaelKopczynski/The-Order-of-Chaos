// Inherit the parent event
event_inherited();
image_speed = 0.25

if obj_controller.day == 1 {
	sprite_index = spr_sid
} else if obj_controller.day == 2 {
	sprite_index = spr_sid_lying_down	
} else if obj_controller.day == 3 {
	sprite_index = spr_sid_sleep
} else if obj_controller.day == 4 {
	if obj_controller.medicineTaken {
		sprite_index = spr_sid
	} else {
		sprite_index = spr_sid_sleep
	}
} else if obj_controller.day == 5 {
	sprite_index = spr_sid
}

if obj_controller.night {
	sprite_index = spr_sid_sleep	
}

if room == rm_outside {
	if obj_controller.sidFollowing {
		if obj_controller.byFrontDoor { 
			x = 37
		} else {
			x = 720
		}
	} else {
	instance_destroy()
	}
}

if obj_controller.sidFollowing and room == rm_house {
	x = 1329
}


//yes sid is the controller for the room sue me 

if !obj_controller.night {
	layer_destroy(layer_get_id("Color"))
	layer_destroy(layer_get_id("Contrast"))
}