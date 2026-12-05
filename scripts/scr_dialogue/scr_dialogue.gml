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
		
		case "front_door":
		if !obj_controller.seenRentSlip or !obj_controller.seenNews1{
			scr_text("*I should check the mail first*")
		} else {
			room_goto(rm_outside)
		}
		break;
		
		
		case "outside_door":
		if !obj_controller.night {
			scr_text("I'll be late for work if I go back up")
		} else {
			room_goto(rm_house)
		}
		break;
		
		case "tonys_door":
		if !obj_controller.night {
			room_goto(rm_work)
		}
		break;
		
		
		#endregion
		
		case "order_default":
		scr_text("Be on your way, civilian.")
		break;
		
		case "sid":
		if obj_controller.day = 1 {
			scr_start("m1h_sid")
		}
		break;
		
		case "lucy":
		if obj_controller.day = 1 {
			scr_start("m1s_lucy")
		}
		break;
		
		
		#region day 1
		// -------------------------- [DAY 1] ---------------------------------------
		
		case "m1h_landlord":
		scr_text("Last chance Oli. I ain’t got no favors left to give out here. Have the rent by Friday or you’re out.")
		//TODO: show paper with big $1000 on it
		obj_controller.talkedWithLandlord = true;
		break; 
		
		
		case "m1h_sid":
		scr_text("*Sid sits staring blankly at his colored pencils*")
		scr_option("Not in a coloring mood today?", "m1h_sid-1")
		break;
		
		case "m1h_sid-1":
		scr_text("I’m just not feeling very good...")
		scr_text("I thought Dr. Menga was supposed to have my medicine by now.")
		scr_option("I'm sure she will soon.", "close")
		break;
		
		case "wedding_ring":
		scr_text("*You look at the ring with a blank expression*")
		scr_option("Take", "wedding_ring-take")
		scr_option("Leave", "close")
		break;
		
		case "wedding_ring-take":
		//TODO: logic for taking wedding ring
		destroy_textbox()
		break;
		
		
		//tom morning 1
		
		case "m1s_tom":
		scr_text("Hello! Is there anything we can do for you?")
		scr_option("We?", "m1s_tom-1")
		scr_option("Goodbye", "close")
		break;
		
		case "m1s_tom-1":
		scr_text("We, The Order, of course! I am Tom, an Order representative.")
		scr_option("Are you human?", "m1s_tom-1-1")
		scr_option("Goodbye", "close")
		break;
		
		case "m1s_tom-1-1":
		scr_text("It may seem so, but I am a non-defense oriented model created to give a sense of familiarity to you and your fellow humans!") 
		scr_text("Let me know if there is anything you need.")
		scr_option("A thousand dollars", "m1s_tom-1-1-1")
		scr_option("Goodbye", "close")
		break;
		
		case "m1s_tom-1-1-1":
		scr_text("No model ever carries money or valuables on their persons. However, The Order offers a financial incentive in exchange for information.")
		scr_option("Information?", "m1s_tom-1-1-1-1")
		scr_option("You wouldn’t consider that CPU in there valuable?", "m1s_tom-1-1-1-2")
		scr_option("Goodbye", "close")
		break;
		
		case "m1s_tom-1-1-1-1":
		scr_text("The Order has become interested in a group referring to themselves as \"The Beating Hearts.\"")
		scr_text("We believe they are responsibile for criminal and disorderly acts reported in this area.")
		scr_option ("Never heard of them.", "m1s_tom-1-1-1-1-1")
		scr_option("I’ll Keep an eye out", "m1s_tom-1-1-1-1-2")
		scr_option("Goodbye", "close")
		break;
		
		case "m1s_tom-1-1-1-2":
		scr_text("While the CPUs are indeed valuable, they are property of The Order. Extraction of parts is dangerous and a crime.")
		scr_option("Noted.", "close")
		break;
		
		case "m1s_tom-1-1-1-1-1":
		scr_text("If that changes, you can find me here every morning!")
		break;
		
		case "m1s_tom-1-1-1-1-2":
		scr_text("The Order appreciates your commitment to a cleaner, safer future. I’ll be here every morning, you may report directly to me if you hear anything!")
		break;
		
		
		//Lucy morning 1
		
		case "m1s_lucy":
		scr_text("Care for a flower?")
		scr_option("How much?", "m1s_lucy-1")
		scr_option("Get lost.", "m1s_lucy-2")
		break;
		
		case "m1s_lucy-1":
		scr_text("5 Bucks")
		scr_option("Alright ($5)", "m1s_lucy-1-1")
		scr_option("No thanks.", "m1s_lucy-1-2")
		break;
		
		case "m1s_lucy-2":
		scr_text("Whatever man")
		//TODO: logic for lucy dislike
		break;
		
		case "m1s_lucy-1-1":
		//TODO: payment logic
		scr_text("Thanks man, stay safe out there.")
		scr_text("*The flower is lengthy and nearly wilted, yet its red remains vibrant as blood.*")
		break;
		
		case "m1s_lucy-1-2":
		scr_text("Don’t blame you. I wouldn’t buy them either.")
		break;
		
		case "m1s_lucy_bought":
		scr_text("One per patron, sorry")
		break;
		
		case "m1s_lucy_return":
		scr_text("Change your mind?")
		scr_option("Yep ($5)", "m1s_lucy-1-1")
		scr_option("Nope", "leave")
		break;
		
		
		//morning 1 work
		
		case "m1w_tony":
		scr_text("Got it all set up for you in there, don’t screw it up.")
		scr_goto("m1w_workroom")
		break;
		
		case "m1w_workroom":
		//TODO: logic to go to workroom
		break;
		
		case "m1w_tony_end":
		scr_text("Good work, here's your share")
		//TODO: payment logic
		scr_goto("m1w_workroom")
		break;
		
		case "n1s-arrested":
		scr_text("DEATH TO THE ORDER!! THE BEATING HEARTS WILL OVERCOME!")
		scr_option("What?","n1s-arrested-1")
		break;
		
		case "n1s-arrested-1":
		scr_text("n1s-arrested-1")
		break;
		
		case "n1s-arrested_2nd":
		scr_text("MY BRAIN IS NOT YOUR PROPERTY")
		scr_text("Be on your way civilian or face criminal charges.")
		break;
		
		case "n1s-arrested_3rd":
		scr_text("You have impeded justice, The Order now places you under arrest.")
		scr_goto("ENDING - 20 WATTS")
		break;
		
		case "n1s-patroller":
		scr_text("Be on your way, civilian")
		break;
		
		case "n1h-sid":
		scr_text("*Best not to wake him*")
		break;
		
		#endregion
		
		// -------------------------- [DAY 2] ---------------------------------------
		
		
		
		
		case "ENDING - 20 WATTS":
		//TODO: room logic
		//TODO: shock logic
		scr_text("It doesn't hurt.")
		scr_text("And I can’t remember much.")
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