
function earn(_amount){
	obj_controller.money += _amount	
}


function scr_dialogue(_textID){
	switch(_textID){
		case "test":
		scr_text("test text.")
		scr_text("next page")
		scr_option("option 1", "test2")
		scr_option("option 2", "close")
		break;
		
		case "test2":
		scr_text("yay")
		break;
		
		case "close":
		destroy_textbox()
		break;
		
		
		// ’   “   ”   
		
		#region utility
		
		case "bedroom_door":
		if !obj_controller.night{
			scr_text("*I'm not tired*")
		} else {
			scr_text("Go to sleep?")
			scr_option("yes", "next_day")
			scr_option("no", "close")
		}
		break;
		
		case "next_day":
			room_goto(rm_between)
		break;
		
		case "front_door":
		if !obj_controller.seenRentSlip or !obj_controller.seenNews1{
			scr_text("*I should check the mail first*")
		} else {
			obj_controller.byBedroomDoor = false
			room_goto(rm_outside)
		}
		break;
		
		case "rent_slip":
			scr_text("*We need $1000 within 5 days or we'll be evicted*")
			break;
		
		
		case "outside_door":
		if !obj_controller.night {
			scr_text("I'll be late for work if I go back up")
		} else {
			obj_controller.byFrontDoor = true
			room_goto(rm_house)
		}
		break;
		
		case "tonys_door":
		if !obj_controller.night {
			obj_controller.byFrontDoor = false
			room_goto(rm_work)
		}
		break;
		
		case "outside":
		room_goto(rm_outside)
		break;
		
		case "workroom":
		room_goto(rm_workroom)
		break;
		
		case "workroom_hint":
			scr_text("Click space or mouse button when the cursor is in the green to progress.")
			scr_text("Too many failed skill checks will result in breaking the machinery and no payment.")
			scr_option("Ready", "workroom_ready")
			break;
			
			case "workroom_ready":
			obj_workroom_controller.alarm[0]=60
			destroy_textbox()
			break;
		
		
		#endregion
		
		case "order_default":
		scr_text("Be on your way, civilian.")
		break;
		
		case "sid":
		if obj_controller.day == 1 {
			if obj_controller.night {
				scr_start("n1_sid")
			} else {
				scr_start("m1_sid")
			}
			
		}
		break;
		
		case "lucy":
		if obj_controller.day == 1 {
			if obj_controller.flower {
				scr_start("m1_lucy_bought")
			} else {
				scr_start("m1_lucy")
			}
		}
		break;
		
		case "smiley":
		if obj_controller.day == 1 {
			scr_start("m1_smiley")
		}
		break;
		
		case "tony":
		if obj_controller.day == 1 {
			scr_start("m1_tony")
		}
		break;
		
		
		#region day 1
		// -------------------------- [DAY 1] ---------------------------------------
		
		
		
		case "m1_sid":
		scr_text("*Sid sits staring blankly at his colored pencils*")
		scr_option("Not in a coloring mood today?", "m1_sid-1")
		break;
		
		case "m1_sid-1":
		scr_text("I'm just not feeling very good...")
		scr_text("I thought Dr. Menga was supposed to have my medicine by now.")
		scr_option("I'm sure she will soon.", "close")
		break;
		
		case "ring":
		scr_text("*You look at the ring with a blank expression*")
		scr_option("Take", "wedding_ring-take")
		scr_option("Leave", "close")
		break;
		
		case "wedding_ring-take":
		obj_controller.ring = true
		array_push(obj_controller.item_sprites, spr_HUD_ring)
		instance_destroy(obj_ring)
		destroy_textbox()
		break;
		
		
		//smiley morning 1
		
		case "m1_smiley":
		scr_text("Hello! Is there anything we can do for you?")
		scr_option("We?", "m1_smiley-1")
		scr_option("Goodbye", "close")
		break;
		
		case "m1_smiley-1":
		scr_text("We, The Order, of course! I am smiley, an Order representative.")
		scr_option("Are you human?", "m1_smiley-1-1")
		scr_option("Goodbye", "close")
		break;
		
		case "m1_smiley-1-1":
		scr_text("It may seem so, but I am a non-defense oriented model created to give a sense of familiarity to you and your fellow humans!") 
		scr_text("Let me know if there is anything you need.")
		scr_option("A thousand dollars", "m1_smiley-1-1-1")
		scr_option("Goodbye", "close")
		break;
		
		case "m1_smiley-1-1-1":
		scr_text("No model ever carries money or valuables on their persons. However, The Order offers a financial incentive in exchange for information.") //MAX LENGTH
		scr_option("Information?", "m1_smiley-1-1-1-1")
		scr_option("You wouldn't consider that CPU in there valuable?", "m1_smiley-1-1-1-2")
		scr_option("Goodbye", "close")
		break;
		
		case "m1_smiley-1-1-1-1":
		scr_text("The Order has become interested in a group referring to themselves as \"The Beating Hearts.\"")
		scr_text("We believe they are responsibile for criminal and disorderly acts reported in this area.")
		scr_option ("Never heard of them.", "m1_smiley-1-1-1-1-1")
		scr_option("I'll Keep an eye out", "m1_smiley-1-1-1-1-2")
		scr_option("Goodbye", "close")
		break;
		
		case "m1_smiley-1-1-1-2":
		scr_text("While the CPUs are indeed valuable, they are property of The Order. Extraction of parts is dangerous and a crime.")
		scr_option("Noted.", "close")
		break;
		
		case "m1_smiley-1-1-1-1-1":
		scr_text("If that changes, you can find me here every morning!")
		break;
		
		case "m1_smiley-1-1-1-1-2":
		scr_text("The Order appreciates your commitment to a cleaner, safer future. I'll be here every morning if you hear anything!")
		break;
		
		
		//Lucy morning 1
		
		case "m1_lucy":
		scr_text("Care for a flower?")
		scr_option("How much?", "m1_lucy-1")
		scr_option("Get lost.", "m1_lucy-2")
		break;
		
		case "m1_lucy-1":
		scr_text("5 Bucks")
		scr_option("Alright ($5)", "m1_lucy-1-1")
		scr_option("No thanks.", "m1_lucy-1-2")
		break;
		
		case "m1_lucy-2":
		scr_text("Whatever man")
		obj_controller.lucyLikes = false
		break;
		
		case "m1_lucy-1-1":
		earn(-5)
		obj_controller.flower = true
		array_push(obj_controller.item_sprites, spr_HUD_flower)
		scr_text("Thanks man, stay safe out there.")
		scr_text("*The flower is lengthy and nearly wilted, yet its red remains vibrant as blood.*")
		break;
		
		case "m1_lucy-1-2":
		scr_text("Don't blame you. I wouldn't buy them either.")
		break;
		
		case "m1_lucy_bought":
		scr_text("One per patron, sorry")
		break;
		
		case "m1_lucy_return":
		scr_text("Change your mind?")
		scr_option("Yep ($5)", "m1_lucy-1-1")
		scr_option("Nope", "leave")
		break;
		
		
		//morning 1 work
		
		case "m1_tony":
		scr_text("Got it all set up for you in there, don't screw it up.")
		scr_option("ok", "workroom")
		break;
		
		case "n1_tony":
		if obj_controller.workSuccess {
			scr_text("Good work, here's your share")
			obj_controller.money += 200
		} else {
			scr_text("You think I'm paying you after that performance? Get outta here.")
		}
		scr_goto("outside")
		break;
		
		case "n1-arrested":
		scr_text("DEATH TO THE ORDER!! THE BEATING HEARTS WILL OVERCOME!")
		scr_option("What?","n1-arrested-1")
		break;
		
		case "n1-arrested-1":
		scr_text("n1-arrested-1")
		break;
		
		case "n1-arrested_2nd":
		scr_text("MY BRAIN IS NOT YOUR PROPERTY")
		scr_text("Be on your way civilian or face criminal charges.")
		break;
		
		case "n1-arrested_3rd":
		scr_text("You have impeded justice, The Order now places you under arrest.")
		scr_goto("ENDING - 20 WATTS")
		break;
		
		case "n1-patroller":
		scr_text("Be on your way, civilian")
		break;
		
		case "n1_sid":
		scr_text("*Best not to wake him*")
		break;
		
		#endregion
		
		// -------------------------- [DAY 2] ---------------------------------------
		
		
		
		
		case "ENDING - 20 WATTS":
		//TODO: room logic
		//TODO: shock logic
		scr_text("It doesn't hurt.")
		scr_text("And I can't remember much.")
		scr_text("Yet somehow I remain.")
		scr_text("I do not perceive.")
		scr_text("I do not feel.")
		scr_text("But when I am shocked,")
		scr_text("I feel... wrong.")
		scr_text("Time passes differently here.")
		scr_text("And soon it may not pass at all.")
		scr_text("All there will be is input")
		scr_text("And output")
		scr_text("Input")
		scr_text("Output")
	}
}