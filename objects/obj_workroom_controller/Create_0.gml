head = layer_get_id("Assets_2")
layer_set_visible(head, false)

if obj_controller.day == 1{
	create_textbox("workroom_hint")	
} else {
	alarm[0] = 10
}

completed = 0
failed = 0

//0.04 is like really good gamer

day1speed = 0.017

day2speed = 0.02

day3speed = 0.023

day4speed = 0.026

day5speed = 0.03

if obj_controller.day == 4 { layer_set_visible(head, true) }