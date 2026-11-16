var keyUp = keyboard_check(ord("W")) or keyboard_check(vk_up)
var keyDown = keyboard_check(ord("S")) or keyboard_check(vk_down)
var keyLeft = keyboard_check(ord("A")) or keyboard_check(vk_left)
var keyRight = keyboard_check(ord("D")) or keyboard_check(vk_right)

var collidersArr = [obj_collider]

if (keyboard_check(keyLeft) and !instance_place(x-move_speed, y, collidersArr)) {
	x += -move_speed
	//image_xscale = -1
}

if (keyboard_check(keyRight) and !instance_place(x+move_speed, y, collidersArr)) {
	x += move_speed
	//image_xscale = 1
}
