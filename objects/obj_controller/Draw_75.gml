
if seenRentSlip {
	draw_sprite_ext(spr_HUD_money, 0, moneyHUDx, moneyHUDy, scaleHUD, scaleHUD, 0, c_white, 1)
	draw_set_font(fnt_HUD)
	draw_set_color(c_white)
	draw_text(moneyHUDx + money_text_x_offset, moneyHUDy + money_text_y_offset , money);
}

for (i = 1; i <= array_length(item_sprites); i ++){
	thisX = moneyHUDx - itemsHUDxDiff * i
	draw_sprite_ext(item_sprites[i-1] ,0, thisX, moneyHUDy, scaleHUD, scaleHUD, 0, c_white, 1)
}