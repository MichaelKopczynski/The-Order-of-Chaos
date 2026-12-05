if !active {exit}

line_pos = line_pos + line_speed * line_direction
if line_pos >= 1 or line_pos <= 0{
	line_direction *= -1
}

if mouse_check_button_pressed(mb_left) or keyboard_check(vk_space){
	active = false
	
	if line_pos >= safezone_start and line_pos <= safezone_end {
		obj_workroom_controller.completed += 1
		obj_workroom_controller.alarm[0] = 60
	} else {
		obj_workroom_controller.failed += 1
		obj_workroom_controller.alarm[0] = 60
	}
	instance_destroy()
}