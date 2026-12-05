//sprite_scale = 5
walking_speed = 2

depth = -99
image_speed = 0

image_xscale = sprite_scale
image_yscale = sprite_scale

if room == rm_house and instance_exists(obj_controller){
	
	if obj_controller.byBedroomDoor { 
		x = 154 
	} else {
		x = 1313 
		camera_set_view_pos(view_camera[0], 413, 0)
		image_xscale = -sprite_scale
	}	
}

if room == rm_outside {
	if obj_controller.byFrontDoor { 
		x = 50 
	} else {
		x = 696 
		camera_set_view_pos(view_camera[0], 596, 0)
		image_xscale = -sprite_scale
	}	
}