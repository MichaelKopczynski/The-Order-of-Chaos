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

day = 1                   
night = false

talkedWithSid =false
seenNews = false
workSuccess = false

byBedroomDoor = true
byFrontDoor = true

lucyLikes = true

ringSold = false
medicineTaken = false

headTaken = false
apprehensive = false

sidFollowing = false
smileyTurned = false
smileyDeactivated = false


item_sprites = []
	
money = 58
ring = false
flower = false
medicine = false
drawing = false
wrench = false

ending = -1
// 0 = sid perishes , 1 = arrested, 2 = win w/ the beating hearts, 3= loss broke, 4 = win at what cost



var day1 {
	seenRentSlip = false
}
	
	
