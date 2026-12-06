if !obj_controller.seenRentSlip {
	image_index = 1
} else {
	image_index = 0
}

if obj_controller.night {
	instance_destroy() 
}

target_sprite = noone

switch obj_controller.day {
	
	case 1:
	target_sprite = spr_news1
	break;
	
	case 2:
	target_sprite = spr_newspaper2
	break;
	
	case 3:
	target_sprite = spr_newspaper3
	break;
	
	case 4:
	target_sprite = spr_newspaper4
	break;
	
	case 5:
	target_sprite = spr_newspaper5
	break;
	
}



viewingSlip = false

viewing = false
visible = true


gui_h = display_get_gui_height()
gui_w = display_get_gui_width()

slip_h = sprite_get_height(spr_rent_slip)
slip_w = sprite_get_width(spr_rent_slip)
slip_scale = min( floor(gui_h/slip_h),floor(gui_w/slip_w))
slipy_pos = (gui_h -slip_h*slip_scale)/2
slipx_pos = (gui_w - slip_w*slip_scale)/2

news_h = sprite_get_height(spr_news1)
news_w = sprite_get_width(spr_news1)
news_scale = min( floor(gui_h/news_h),floor(gui_w/news_w))
newsy_pos = (gui_h -news_h*slip_scale)/2
newsx_pos = (gui_w - news_w*slip_scale)/2