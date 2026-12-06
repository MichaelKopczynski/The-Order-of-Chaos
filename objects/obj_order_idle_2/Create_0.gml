alarm[0] = 30;
spriteLayerID = "Instances"
bubbleInstance = noone

if obj_controller.day == 1 {
	if obj_controller.night {
		instance_destroy()
	} else {
		instance_destroy()
	}
} else if obj_controller.day == 2 {
	if obj_controller.night {
		x = 572
		y = 66
	} else {
		instance_destroy()
	}
} else if obj_controller.night {
	instance_destroy()
	
} else if obj_controller.day == 3 {
	x = 216
	y = 68
} else if obj_controller.day == 4 {
	x = 685
	y = 41
}