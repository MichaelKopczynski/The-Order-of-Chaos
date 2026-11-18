
// Speech bubble pop-up logic
if (distance_to_object(obj_player) <= interactionRange and bubbleInstance == noone){
		bubbleInstance = layer_sprite_create(spriteLayerID, x + speechBubbleXOffset, y + speechBubbleYOffset, spr_speech_bubble)
}
	
//speech bubble removal
if (distance_to_object(obj_player) > interactionRange and bubbleInstance != noone) {
	layer_sprite_destroy(bubbleInstance)
	show_debug_message("destroyed bubble")
	bubbleInstance = noone
}