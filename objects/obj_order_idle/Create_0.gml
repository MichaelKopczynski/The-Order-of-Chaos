alarm[0] = 30;
spriteLayerID = "Instances"
bubbleInstance = noone

if obj_controller.day == 1 {
	if obj_controller.night {
		x = 396
		y = 69
	} else {
		x = 612
		y = 71
	}
} else if obj_controller.day == 2 {
	if obj_controller.night {
		x = 341
		y = 66
	} else {
		x = 206
		y = 69
	}
} else if obj_controller.night {
	instance_destroy()
	
} else if obj_controller.day == 3 {
	x = 504
	y = 68

} else if obj_controller.day == 4 {
	x = 296
	y = 70
}