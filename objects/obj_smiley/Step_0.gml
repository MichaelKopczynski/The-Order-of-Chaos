event_inherited();
if obj_controller.smileyTurned and !obj_controller.smileyDeactivated{

	alarm[0] = -1
	alarm[1] = -1
	image_index =2 
	
	if !skillCheckStarted {
		skillCheckStarted = true
		alarm[2] = 10
	}
	
} else if obj_controller.smileyDeactivated {

	alarm[0] = -1
	alarm[1] = -1
	image_index = 3
	
}