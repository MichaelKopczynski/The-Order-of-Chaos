// 0 = sid perishes , 1 = arrested, 2 = win w/ the beating hearts, 3= loss broke, 4 = win at what cost


switch obj_controller.ending{
	
	 case 0:
		sprite_index = spr_loss_sid;
	 break;
	 
	 case 1:
		sprite_index = spr_loss_arrest;
	 break;
	 
	 case 2:
		sprite_index = spr_win_tbh;
	 break;
	 
	 case 3:
		sprite_index = spr_loss_kickedout;
	 break;
	 
	 case 4:
		sprite_index = spr_win_rich;
	 break;
	
}