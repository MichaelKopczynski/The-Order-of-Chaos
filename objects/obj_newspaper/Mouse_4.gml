if viewing == false and viewingSlip == false {
	if !obj_controller.seenRentSlip {
		viewingSlip = true
		image_index = 0
	} else {
		viewing = true
		image_alpha = 0
	}
	mouse_clear(mb_left);
}