
if !obj_controller.sidFollowing {
	event_inherited();
} else {
	if (sprite_index != spr_sid_walk){ 
		sprite_index = spr_sid_walk
		layer_sprite_destroy(bubbleInstance)
		}
	
	if speed == 0 {
		image_speed = 0	
	} else {
		image_speed = 1
	}
	
	oli = instance_find(obj_player, 0)
	y = oli.y
	
	diff_x = oli.x -x

	if room == rm_house {
	
		if diff_x > 75 {
			direction = 0
			speed = 3
			image_xscale = 5
		
		} else if diff_x < -75 {
			direction = 180
			speed = 3
			image_xscale = -5	
		} else {
			speed = 0
			image_index = 0
		}
	
	} else if room == rm_outside {
	
		if diff_x > 15 {
			direction = 0
			speed = 0.6
			image_xscale = 1
		
		} else if diff_x < -15 {
			direction = 180
			speed = 0.6
			image_xscale = -1	
		} else {
			speed = 0
			image_index = 0
		}
	
	}
}
