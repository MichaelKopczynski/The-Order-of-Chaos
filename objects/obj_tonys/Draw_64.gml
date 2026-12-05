if !instance_exists(obj_textbox){
	bubble = draw_sprite_ext(spr_speech_bubble, -1, 480,128,4,4,0,c_white,1)
	with bubble {
		image_speed = 0.05
	}
}