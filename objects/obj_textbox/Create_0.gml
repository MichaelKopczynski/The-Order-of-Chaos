//-----[Fetch gui]-----
gui_h = display_get_gui_height()
gui_w = display_get_gui_width()

//-----[Portraits]-----
//portrait = spr_other_portrait
portrait_x = 48
portrait_y = 16
portrait_scale = 2


//-----[Box Parameters]-----

textbox_spr = spr_txtbx
margin = 32
padding = 32

tb_height = 128
tb_width = 896

line_sep = 40 //vertical line spacing
line_width = tb_width - padding*2 

tb_x = margin
tb_y = 0

tb_text_x = tb_x + padding
tb_text_y = tb_y + padding

//-----[Text Variables]-----

page = 0
goto = noone
page_number = 0
text[0] = ""
text_length[0] = string_length(text[0])
curr_char = 0
text_speed = 1
text_color = c_white

setup = false

sound_idx = snd_dialogue
typing_sound = noone

//-----[Name Tag]-----
nametag = ""
tb_padding = 10

//-----[Options]-----
option[0] = ""
option_link_id[0] = -1
option_pos = -1;
option_count = 0;

option_pad_h = padding
option_pad_v = 12
option_h_offset = 20
option_h_select_offset = 20

//clear mouse buffer
mouse_clear(mb_left);