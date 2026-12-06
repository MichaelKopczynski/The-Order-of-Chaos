if !instance_exists(obj_fade) {
	instance_destroy(obj_controller)
	fadeout = instance_create_depth(0,0,-9999, obj_fade)
	fadeout.target_room = rm_start
}