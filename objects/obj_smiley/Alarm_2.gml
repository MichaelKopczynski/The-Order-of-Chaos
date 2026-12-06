if completed >= 5 {
		
	obj_controller.smileyDeactivated = true
	array_push(obj_controller.item_sprites, spr_HUD_CPU)
	image_index = 3
	create_textbox("m5_smiley_success")
		
} else if failed >= 3 {
	obj_controller.smileyTurned = false
	alarm[1] = 20
	create_textbox("m5_smiley_fail")
		
} else {
	skillcheck = instance_create_depth(0,0,0,obj_skill_check)
	skillcheck.width = random_range(0.8,0.15)
	skillcheck.line_speed = 0.03
}