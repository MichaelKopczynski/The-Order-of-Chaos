#region GUI LOGIC

gui_w = display_get_gui_width()
gui_h = display_get_gui_height()

margin = 16
padding = 8
scaleHUD = 3

moneyHUDx = gui_w - sprite_get_width(spr_HUD_money) * scaleHUD - margin
moneyHUDy = gui_h - sprite_get_height(spr_HUD_money) * scaleHUD - margin

money_text_x_offset = 28
money_text_y_offset = 10

itemsHUDxDiff = sprite_get_width(spr_HUD_item) * scaleHUD + padding

#endregion

 //reset to 1, 3 false, 2 true, then all falses in inv, and seen rent false

day = 2 //1                   
night = false
seenNews = false
workSuccess = false

byBedroomDoor = true
byFrontDoor = true

var inventory {
	item_sprites = []
	
	money = 63
	ring = false
	flower = true //false
	medicine = false
	drawing = false
	wrench = false
}

lucyLikes = false //true

var day1 {
	seenRentSlip = true //false
}
	
	
