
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
			obj_controller.byBedroomDoor = true
			room_goto(rm_between)
		break;
		
		case "front_door":
		if !obj_controller.seenRentSlip or !obj_controller.seenNews{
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
		} else if obj_controller.day == 2 {
			if obj_controller.night {
				scr_start("n1_sid")
			} else {
				scr_start("m2_sid")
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
		} else if obj_controller.day == 2 {
			if obj_controller.lucyLikes {
				scr_start("m2_lucy")	
			} else {
				scr_start("m2_lucy_dislike")	
			}
		}
		break;
		
		case "smiley":
		if obj_controller.day == 1 {
			scr_start("m1_smiley")
		} else if obj_controller.day == 2 {
			scr_start("m2_smiley")
		}
		break;
		
		case "tony":
		if obj_controller.day == 1{
		
			if obj_controller.night {
				scr_start("n1_tony")
			} else {
				scr_start("m1_tony")
			}
		} else if obj_controller.day == 2 {
			if obj_controller.night {
				scr_start("n2_tony")
			} else {
				scr_start("m2_tony")
			}
		}
		break;
		
		//scr_text("No model ever carries money or valuables on their persons. However, The Order offers a financial incentive in exchange for information.") //MAX LENGTH
		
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
		
		case "n1-patroller":
		scr_text("Be on your way, civilian")
		break;
		
		case "n1_sid":
		scr_text("*Best not to wake him*")
		break;
		
		#endregion
		
		
		#region DAY 2
		
		case "m2_sid":
		scr_text("Still not feeling any better... I think I’m gonna lie down a little longer")
		scr_text("*He needs to get medicine soon...*")
		break;
		
		
		case "m2_smiley":
		scr_text("Hello! Is there anything we can do for you?")
		scr_option("Do you know where Dr. Menga is?", "m2_smiley-1")
		scr_option("I have someone to report.","m2_smiley-2")
		scr_option("Goodbye.", "close")
		break;
		
		case "m2_smiley-1":
		scr_text("I have no records of a Dr. Menga. Perhaps you could specify what information you are looking for?")
		scr_option("The pharmacist, she had something for me.", "m2_smiley-1-1")
		break;
		
		case "m2_smiley-1-1":
		scr_text("We have no records of her available at this time. We apologize for the inconvenience.")
		break;
		
		case "m2_smiley-2":
		scr_text("We appreciate your duty reporting suspicious activity. Who would you like to report?")
		scr_option("The girl selling flowers", "m2_smiley-2-1")
		scr_option("Nevermind", "close")
		break;
		
		case "m2_smiley-2-1":
		scr_text("We have noted your report and will do our best to investigate and bring order to the situation!")
		break;
		
		case "m2_lucy":
		scr_text("Care for a flow- oh hey its you again.")
		scr_option("Still here?", "m2_lucy-1")
		scr_option("I'll take a flower ($5)", "m2_lucy-2")
		scr_option("Goodbye", "close")
		break;
		
		case "m2_lucy-1":
		scr_text("Guess so. Nowhere else to go really.")
		scr_option("Have you seen Dr. Menga?", "m2_lucy-1-1")
		scr_option("What do you mean?", "m2_lucy-1-2")
		break;
		
		case "m2_lucy-1-1":
		scr_text("Oh that's the pharmacist right? She hasn’t come by for a few days.")
		scr_text("Nice woman, treats us like human beings")
		scr_option("Us?", "m2_lucy-1-1-1")
		scr_option("Let me know if you see her.", "m2_lucy-1-1-2")
		break;		
		
		case "m2_lucy-1-1-1":
		scr_text("Oh... just me and some friends who hung out here")
		scr_option("Where are they?", "m2_lucy-1-1-1-1")
		break;
		
		case "m2_lucy-1-1-1-1":
		scr_text("Gone. You should probably get going.")
		scr_option("Ok...", "close")
		break;
		
		case "m2_lucy-1-1-2":
		scr_text("Will do. Stay safe.")
		break;
		
		case "m2_lucy-1-2":
		scr_text("I mean... well, there's nowhere for me to go... ")
		scr_text("That's the point of selling the flowers, bargaining not begging, at least in the clankers eyes.")
		scr_option("Are they after you?", "m2_lucy-1-2-1")
		break;
		
		case "m2_lucy-1-2-1":
		scr_text("Me? Not yet. But they’re locking up people on the street for whatever justifiable reason they can find.")
		scr_text("Anyways, you should probably get going before you draw any more attention.")
		scr_option("Ok", "close")
		break;
		
		case "m2_lucy-2":
		earn(-5)
		obj_controller.flower = true
		array_push(obj_controller.item_sprites, spr_HUD_flower)
		scr_text("Haha alright. Thanks.")
		break;
		
		case "m2_lucy_dislike":
		scr_text("Care for a flow- oh its you, should I go ahead and get lost?")
		scr_option("Listen, I’m sorry", "m2_lucy_dislike-1")
		scr_option("Yeah, you should.", "m2_lucy_dislike-2")
		break;
		
		case "m2_lucy_dislike-1":
		scr_text("It’s whatever. It happens... I guess.")
		obj_controller.lucyLikes = true
		scr_option("I'll take a flower ($5)", "m2_lucy-2")
		scr_option("Goodbye", "close")
		break;
		
		case "m2_lucy_dislike-2":
		scr_text("Maybe you should stop looking down your nose, pig.")
		break;
		
		
		case "m2_tony":
		scr_text("Ready for another? A little tougher today.")
		scr_option("Yep", "workroom")
		break;
		
		case "n2_tony":
		if obj_controller.workSuccess {
			scr_text("Good work, keep it coming.")
			obj_controller.money += 200
		} else {
			scr_text("You think I'm paying you after that performance? Get outta here.")
		}
		scr_goto("outside")
		break;
		
		case "n2-arrested":
		scr_text("DEATH TO THE ORDER!! THE BEATING HEARTS WILL OVERCOME!")
		scr_option("What?","n2-arrested-1")
		break;
		
		case "n2-arrested-1":
		scr_text("Do not interact with the detainee. Please be on your way.")
		break;
		
		case "n2-arrested_2nd":
		scr_text("MY BRAIN IS NOT YOUR PROPERTY")
		scr_text("Be on your way civilian or face criminal charges.")
		break;
		
		case "n2-arrested_3rd":
		scr_text("You have impeded justice, The Order now places you under arrest.")
		scr_goto("ENDING - 20 WATTS")
		break;
		
		#endregion
		
		#region DAY 3
		
		case "m3_sid":
		scr_text("mm-")
		scr_text("*He's gotten worse. He won't go much longer without medicine.")
		break;
		
		
		case "m3_smiley":
		scr_text("Hello! Is there anything we can do for you?")
		scr_option("What's up with the power?", "m3_smiley-1")
		scr_option("I have someone to report", "m2_smiley-2")
		break;
		
		case "m3_smiley-1":
		scr_text("It is nothing to worry about! Order will be restored soon.")
		scr_option("Ok", "close")
		scr_option("How do you all still have power?", "m3_smiley-1-1")
		break;
		
		case "m3_smiley-1-1":
		scr_text("Solar absorption of course!")
		scr_option("Right.", "close")
		break;
		
		
		case "m3_lucy":
		scr_text("Hey! I was hoping you’d come by, I got word of Dr.Menga")
		scr_option("What happened?", "m3_lucy-1")
		scr_option("Goodbye", "close")
		break;
		
		case "m3_lucy-1":
		scr_text("Don’t worry, she's ok. She skipped town a few days ago.")
		scr_text("Apparently the bots were on her ass for abetting or something.")
		scr_option("Abetting who?", "m3_lucy-1-1")
		scr_option("She had medicine for my son...", "m3_lucy-1-2")
		break;
		
		case "m3_lucy-1-1":
		scr_text("Can’t tell you right now. We’ll talk later, ok?")
		scr_option("Ok.", "close")
		break;
		
		case "m3_lucy-1-2":
		scr_text("Hmm, there might be a way to get it. We’ll talk later, ok?")
		scr_option("Ok.", "close")
		break;
		
		
		case "m3_lucy_negative":
		scr_text("Get lost.")
		scr_option("...", "close")
		break;
		
		
		case "m3_tony":
		scr_text("No power tools today, good luck rookie, you'll need it.")
		scr_option("Great...", "workroom")
		break;
		
		case "n3_tony":
		if obj_controller.workSuccess {
			scr_text("You did it? Damn, here's your cash.")
			obj_controller.money += 200
		} else {
			scr_text("You think I'm paying you after that performance? Get outta here.")
		}
		scr_goto("outside")
		break;
		
		
		case "n3_lucy":
		scr_text("Oh hey!")
		scr_option("You're still here?", "n3_lucy-1")
		scr_option("So about the medicine...", "n3_lucy-2")
		scr_option("Goodbye", "close")
		break;
		
		case "n3_lucy-1":
		scr_text("Yep. No power, no bots. No bots, no hiding.")
		scr_goto("n3_lucy-2")
		break;
		
		case "n3_lucy-2":
		scr_text("Oh, right- I heard that before Dr. Menga left she gave as much as she could to The Beating Hearts.")
		scr_option("The terrorist group?", "n3_lucy-2-1")
		scr_option("Where are they?", "n3_lucy-2-2")
		
		case "n3_lucy-2-1":
		scr_text("To some...")
		scr_goto("n3_lucy-2-2")
		break;
		
		case "n3_lucy-2-2":
		scr_text("I heard they're in the city. I've been on the lookout but haven't seen anything.")
		scr_text("I do know that Sae was allegedly running supply for them. She's probably you're best bet. Or last resort.")
		scr_option("Ok", "close")
		break;
		
		case "n3_lucy_negative":
		scr_text("")
		
		
		
		#endregion
		
		
		
		
		
		
		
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