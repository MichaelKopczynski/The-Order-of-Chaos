function scr_dialogue(_textID){
	switch(_textID){
		case "test":
		scr_text("test text.")
		scr_text("next page")
		scr_option("option 1", "test2")
		scr_option("option 2", "test2")
		break;
		
		case "test2":
		show_debug_message("test2!")
		scr_text("yay")
		break;
	}
}