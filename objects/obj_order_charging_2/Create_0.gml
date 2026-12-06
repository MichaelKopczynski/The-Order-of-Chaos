if obj_controller.day == 1 {
	if obj_controller.night {
		visible = true
	} else {
		visible = false
	}
} else if obj_controller.day == 2 {
	if obj_controller.night {
		visible = true
	} else {
		visible = false
	}
} else {
	visible = false
}