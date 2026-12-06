


if viewingSlip {
	draw_sprite_ext(spr_rent_slip, 0, slipx_pos, slipy_pos, slip_scale, slip_scale, 0, c_white, 1)
	if mouse_check_button_pressed(mb_left){
		obj_controller.seenRentSlip = true
		viewingSlip = false
		create_textbox("rent_slip")
	}
}



if viewing {
	
	draw_sprite_ext(target_sprite, 0, newsx_pos, newsy_pos, news_scale, news_scale, 0, c_white, 1)
	if mouse_check_button_pressed(mb_left){
		viewing = false
		obj_controller.seenNews = true
		visible = false
	}
}
