faster_key = vk_space
next_key = vk_enter

var sx = display_get_gui_width() / room_width
var sy = display_get_gui_height() / room_height



if nametag != "" {
	nametag_x = tb_x + tb_width - sprite_get_width(nametag)
	nametag_y = tb_y - sprite_get_height(nametag) - tb_padding
}


//-----[Drawing setup]----- 
if !setup{
	setup = true
	draw_set_font(fnt_HUD)
	draw_set_valign(fa_top)
	draw_set_halign(fa_left)
	
	for(var p = 0; p < page_number; p++){
		text_length[p] = string_length(text[p]);
	}
}

//-----[Typing effect]-----
if curr_char < text_length[page] {
	
	if !audio_is_playing(sound_idx){
		typing_sound = audio_play_sound(sound_idx, 1, 1)   //TODO
	}
	
	curr_char += text_speed * (1 + keyboard_check(faster_key))
	curr_char = clamp(curr_char, 0, text_length[page])
} else {
	if audio_is_playing(sound_idx){
		audio_stop_sound(sound_idx)
	}
}

//-----[Skipping controls]-----
if keyboard_check_pressed(next_key) or mouse_check_button_pressed(mb_left){
	
	if curr_char == text_length[page] {
		
		//next page OR end dialogue
		if page < page_number-1 {
			page++
			curr_char = 0
		} else {
			//linking text for options
			if option_count > 0{
				if option_pos >=0 {
					create_textbox(option_link_id[option_pos],true)
					instance_destroy()
				}
			}
			 else if goto != noone {
				create_textbox(goto,true)
				instance_destroy()
			} else {
				instance_destroy()
			}
		}
	} else {
		curr_char = text_length[page]
	}
	
}

//-----[Drawing Portrait]-----

//Portrait should be a list of tuples [person, x, y, scale, xflip(1 or -1)]
/**if portrait != noone{
	for (i = 0; i < array_length(portrait); i ++){
		_p = portrait[i][0]
		_px = portrait[i][1]
		_py = portrait[i][2]
		_ps =portrait[i][3]
		_pxs = portrait[i][4]
		draw_sprite_ext(_p, -1, _px, _py, _ps * _pxs, _ps, 0, c_white, 1)
		
	}
}*/

//-----[Drawing textbox]-----
draw_sprite_stretched(textbox_spr, 0 , tb_x, tb_y, tb_width, tb_height)

var curr_text = string_copy(text[page], 0, curr_char)

draw_set_colour(text_color)
draw_text_ext(tb_text_x, tb_text_y, curr_text, line_sep, line_width)

//draw_sprite_ext(portrait, -1, portrait_x, portrait_y, portrait_scale, portrait_scale, 0, c_white, 1)

//-----[Drawing Nametag]-----

if nametag != ""{
	draw_sprite(nametag, 0, nametag_x, nametag_y)
}

//-----[Drawing options]-----
if curr_char == text_length[page] && page == page_number - 1 {
	
	//option_pos += (keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up))
	//option_pos = clamp(option_pos, 0, option_count-1)
	
	for (var op = 0; op < option_count; op++){
		
		//the box
		var option_width = string_width(option[op]) + option_pad_h * 2
		var option_height = string_height(option[op]) + option_pad_v * 2
		
		var option_x = tb_x + tb_width - option_width //+ (real(option_pos==op)*option_h_select_offset)
		var option_y = tb_y + tb_height + option_height*option_count - option_height*(op+1)
		
		draw_sprite_stretched(spr_txtbx, 0, option_x, option_y, option_width, option_height - 1)
		
		//if option_pos == op {
			//draw_sprite(spr_select_arrow,0, tb_x, option_y + option_height/2)
		//}
		
		draw_set_color(c_white)
		draw_text(option_x + option_pad_h, option_y + option_pad_v, option[op])
		
		if point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), option_x, option_y, option_x+option_width, option_y+option_height){
			option_pos = op
		}
		
		
	}
}