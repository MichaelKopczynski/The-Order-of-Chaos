
function earn(_amount){
	obj_controller.money += _amount	
}


function scr_dialogue(_textID){
	switch(_textID){
		
		
		
		// '   "   "   
		
		
		case "cheat":
		if !instance_exists(obj_fade) {
			obj_controller.ending = 3
			fadeout = instance_create_depth(0,0,-9999, obj_fade)
			fadeout.target_room = rm_loss
		}
		
		
		
		#region utility
		
		case "close":
		destroy_textbox()
		break;
		
		case "bedroom_door":
		if !obj_controller.night {
			scr_text("*I'm not tired*")
		} else {
			if obj_controller.day < 5 {
				scr_text("Go to sleep?")
				scr_option("yes", "next_day")
				scr_option("no", "close")
			} else {
				if obj_controller.money >= 1000{
					scr_text("Hopefully the weekend will be kinder...")
					scr_goto("ENDING - RICH")
				} else {
					scr_text("*Atlest you I get to sleep in a bed one last night*")
					scr_goto("ENDING - BROKE")
				}
			}
		}
		break;
		
		case "next_day":
			obj_controller.byBedroomDoor = true
			fadeout = instance_create_depth(0,0,-9999, obj_fade)
			fadeout.target_room = rm_between
		break;
		
		case "front_door":
		if !obj_controller.talkedWithSid {
			scr_text("*I should check on Sid before leaving*")
		} else if !obj_controller.seenRentSlip or !obj_controller.seenNews{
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
		
		#region characters
		
		case "order_default":
		scr_text("Be on your way, civilian.")
		break;
		
		case "sid":
		obj_controller.talkedWithSid = true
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
		} else if obj_controller.day == 3 {
			if obj_controller.night {
				scr_start("n3_sid")
			} else {
				scr_start("m3_sid")
			}
		} else if obj_controller.day == 4 {
			if obj_controller.night {
				scr_start("n1_sid")
			} else {
				if obj_controller.medicineTaken {
					scr_start("m4_sid")
				} else {
					scr_start("m4_sid_perish")
				}
			}
		} else if obj_controller.day == 5 {
			if obj_controller.night {
				scr_start("n1_sid")
			} else {
				scr_start("m5_sid")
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
		} else if obj_controller.day == 3 {
			if obj_controller.night {
				if obj_controller.lucyLikes {
					scr_start("n3_lucy")	
				} else {
					scr_start("n3_lucy_negative")	
				}
			} else {
				if obj_controller.lucyLikes {
					scr_start("m3_lucy")	
				} else {
					scr_start("m3_lucy_negative")	
				}
			}
		} else if obj_controller.day == 4 {
			scr_start("n4_lucy")
		} else if obj_controller.day == 5 {
			scr_start("m5_lucy")
		}
		
		
		break;
		
		case "smiley":
		if obj_controller.day == 1 {
			scr_start("m1_smiley")
		} else if obj_controller.day == 2 {
			scr_start("m2_smiley")
		} else if obj_controller.day == 3 {
			scr_start("m3_smiley")
		} else if obj_controller.day == 4 {
			scr_start("m4_smiley")
		} else if obj_controller.day == 5 {
			if obj_controller.smileyDeactivated {
				scr_text("*Best not draw attention to him*")	
			} else {
				scr_start("m5_smiley")
			}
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
		} else if obj_controller.day == 3 {
			if obj_controller.night {
				scr_start("n3_tony")
			} else {
				scr_start("m3_tony")
			}
		} else if obj_controller.day == 4 {
			if obj_controller.night {
				scr_start("n4_tony")
			} else {
				if obj_controller.headTaken {
					scr_start("m4_tony-head")
				} else {
					scr_start("m4_tony")
				}
			}
		} else if obj_controller.day == 5 {
			if obj_controller.night {
				scr_start("n5_tony")
			} else {
				scr_start("m5_tony")
			}
		}
		break;
		
		case "sae":
		scr_start("n3_sae")
		break;
		
		#endregion
		
		//scr_text("No model ever carries money or valuables on their persons. However, The Order offers a financial incentive in exchange for information.") //MAX LENGTH
		
		#region DAY 1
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
		scr_text("We, The Order, of course! I am Smiley, an Order representative.")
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
		scr_option("Ok", "workroom")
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
		scr_text("Still not feeling any better... I think I'm gonna lie down a little longer")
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
		scr_text("Oh that's the pharmacist right? She hasn't come by for a few days.")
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
		scr_text("Me? Not yet. But they're locking up people on the street for whatever justifiable reason they can find.")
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
		scr_option("Listen, I'm sorry", "m2_lucy_dislike-1")
		scr_option("Yeah, you should.", "m2_lucy_dislike-2")
		break;
		
		case "m2_lucy_dislike-1":
		scr_text("It's whatever. It happens... I guess.")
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
		scr_text("DEATH TO THE ORDER!! THE BEATING HEARTS WILL PREVAIL!")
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
		scr_goto("ENDING - ARREST")
		break;
		
		#endregion
		
		
		#region DAY 3
		
		case "m3_sid":
		scr_text("mm-")
		scr_text("*He's gotten worse. He won't go much longer without medicine*")
		break;
		
		
		case "m3_smiley":
		scr_text("Hello! Is there anything we can do for you?")
		scr_option("What's up with the power?", "m3_smiley-1")
		scr_option("I have someone to report", "m2_smiley-2")
		scr_option("Goodbye.", "close")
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
		scr_text("Hey! I was hoping you'd come by, I got word of Dr.Menga")
		scr_option("What happened?", "m3_lucy-1")
		scr_option("Goodbye", "close")
		break;
		
		case "m3_lucy-1":
		scr_text("Don't worry, she's ok. She skipped town a few days ago.")
		scr_text("Apparently the bots were on her ass for abetting or something.")
		scr_option("Abetting who?", "m3_lucy-1-1")
		scr_option("She had medicine for my son...", "m3_lucy-1-2")
		break;
		
		case "m3_lucy-1-1":
		scr_text("Can't tell you right now. We'll talk later, ok?")
		scr_option("Ok.", "close")
		break;
		
		case "m3_lucy-1-2":
		scr_text("Hmm, there might be a way to get it. We'll talk later, ok?")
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
		break;
		
		case "n3_lucy-2-1":
		scr_text("To some...")
		scr_goto("n3_lucy-2-2")
		break;
		
		case "n3_lucy-2-2":
		scr_text("I heard they're in the city. I've been on the lookout but haven't seen anything.")
		scr_text("I do know that Sae over there was allegedly running supply for them. She's probably you're best bet. Or last resort.")
		scr_option("Ok", "close")
		break;
		
		case "n3_lucy_negative":
		scr_text("Can you just leave me alone?")
		scr_option("Look I'm sorry", "n3_lucy_negative-1")
		scr_option("Yep", "close")
		break;
		
		case "n3_lucy_negative-1":
		scr_text("Is this the part where I'm supposed to forgive and forget?")
		scr_option("You don't have to.", "n3_lucy_negative-1-1")
		scr_option("Nevermind.", "close")
		break;
		
		case "n3_lucy_negative-1-1":
		scr_text("Whatever. I'm not one for grudges anyway. Have a little more empathy next time, yeah?")
		obj_controller.lucyLikes = true
		scr_option("Do you know where Dr. Menga is?", "n3_lucy_negative-1-1-1")
		scr_option("Goodbye", "close")
		break;
		
		case "n3_lucy_negative-1-1-1":
		scr_text("Not in the past few days. Heard she bailed town after giving her stock to The Beating Hearts.")
		scr_option("The terrorist group?", "n3_lucy-2-1")
		scr_option("Where are they?", "n3_lucy-2-2")
		break;
		
		
		case "n3_sae":
		scr_text("Need sum?")
		scr_option("Medicine", "n3_sae-1")
		scr_option("A tool", "n3_sae-2")
		break;
		
		case "n3_sae-1":
		scr_text("It'll cost ya.")
		scr_option("How much?", "n3_sae-1-1")
		scr_option("It's not yours", "n3_sae-1-2")
		break;
		
		case "n3_sae-1-1":
		scr_text("What you got?")
		if obj_controller.money >= 50 {
			scr_option("$50?","n3_sae-1-1-1")
		}
		if obj_controller.ring {
			scr_option("A ring","n3_sae-1-1-2")
		}
		if obj_controller.flower {
			scr_option("A flower","n3_sae-1-1-3")
		}
		scr_option("Goodbye", "close")
		break;
		
		case "n3_sae-1-1-1":
		scr_text("$90. Take it or leave it")
		if obj_controller.money >= 90 {
			scr_option("Ok ($90)","n3_sae-1-1-1-1")
		}
		scr_option("Any other option?", "n3_sae-1-1-1-2")
		break;
		
		case "n3_sae-1-1-1-1":
		scr_text("Pleasure.")
		earn(-90)
		obj_controller.medicine = true
		array_push(obj_controller.item_sprites, spr_HUD_medicine)
		break;
		
		case "n3_sae-1-1-1-2":
		scr_text("If money ain't your language, happy to trade with you. Been itching for some jewlery heheh.")
		break;
		
		case "n3_sae-1-1-2":
		scr_text("Hmm... I'll take it.")
		obj_controller.ring = false
		obj_controller.ringSold = true
		temp = [];
		for (i=0; i< array_length(obj_controller.item_sprites); i++){
			if obj_controller.item_sprites[i] != spr_HUD_ring {
				array_push(temp, obj_controller.item_sprites[i])	
			}
		}
		obj_controller.item_sprites = temp 
		obj_controller.medicine = true
		array_push(obj_controller.item_sprites, spr_HUD_medicine)
		break;
		
		case "n3_sae-1-1-3":
		scr_text("What do I look like, a charity?")
		break;
		
		case "n3_sae-1-2":
		scr_text("Sure looks like it is")
		scr_option("Whatever, how much?", "n3_sae-1-1")
		scr_option("Some nerve.", "close")
		break;
		
		case "n3_sae-2":
		scr_text("A wrench is all I got.")
		scr_option("I'll take it", "n3_sae-2-1")
		scr_option("Nevermind", "close")
		break;
		
		case "n3_sae-2-1":
		scr_text("What you got?")
		if obj_controller.money >= 50 {
			scr_option("$50?","n3_sae-2-1-1")
		}
		if obj_controller.ring {
			scr_option("A ring","n3_sae-1-1-2")
		}
		if obj_controller.flower {
			scr_option("A flower","n3_sae-1-1-3")
		}
		scr_option("Goodbye", "close")
		break;
		
		case "n3_sae-2-1-1":
		scr_text("$75. Take it or leave it")
		if obj_controller.money >= 75 {
			scr_option("Ok ($75)","n3_sae-2-1-1-1")
		}
		scr_option("Any other option?", "n3_sae-1-1-1-2")
		break;
		
		case "n3_sae-2-1-1-1":
		scr_text("Pleasure.")
		earn(-75)
		obj_controller.wrench = true
		array_push(obj_controller.item_sprites, spr_HUD_wrench)
		break;
		
		
		
		case "n3_sid":
		if obj_controller.medicine {
			if !obj_controller.medicineTaken {
				scr_text("*Sid takes the medicine groggily and falls back asleep*")
				obj_controller.medicineTaken = true
				temp = [];
				for (i=0; i< array_length(obj_controller.item_sprites); i++){
					if obj_controller.item_sprites[i] != spr_HUD_medicine {
						array_push(temp, obj_controller.item_sprites[i])	
					}
				}
				obj_controller.item_sprites = temp
			} else {
				scr_text("*Best to let him sleep*")
			}
		} else {
			scr_text("*His breathing is shallow and weak. He needs medicine.*")
		}
		break;
			
		
		#endregion
		
		
		#region DAY 4
		
		case "m4_sid_perish":
		scr_text("...")
		scr_option("Sid?", "m4_sid_perish-1")
		break;
		
		case "m4_sid_perish-1":
		scr_text("...")
		scr_option("Buddy?", "m4_sid_perish-1-1")
		break; 
		
		case "m4_sid_perish-1-1":
		scr_text("...")
		scr_option("...", "m4_sid_perish-1-1-1")
		break;
		
		case "m4_sid_perish-1-1-1":
		scr_text("...")
		scr_option("...I'm sorry", "ENDING - LOSS")
		break;
		
		case "m4_sid":
		scr_text("*Sid is sitting up and looking better already*")
		scr_option("feeling better champ?", "m4_sid-1")
		break;
		
		case "m4_sid-1":
		scr_text("Yeah! Dr. Menga to the rescue!")
		scr_text("I think I'm gonna make her a drawing")
		scr_option("I'm sure she'll love it...", "close")
		break;
		
		
		case "m4_smiley":
		scr_text("Hello! Is there anything we can do for you?")
		scr_option("The powers still out?", "m4_smiley-1")
		scr_option("I have someone to report", "m4_smiley-2")
		scr_option("What happened by the charging station?", "m4_smiley-3")
		scr_option("Goodbye.", "close")
		break;
		
		case "m4_smiley-1":
		scr_text("Yes, we are doing our very best to restore the power and order you deserve!")
		scr_text("Please keep an eye out for anything suspicious and report back to us!")
		scr_option("Ok", "close")
		break;
		
		case "m4_smiley-2":
		scr_text("We appreciate your duty reporting suspicious activity. Who would you like to report?")
		scr_option("The girl selling flowers", "m2_smiley-2-1")
		scr_option("A lady named Sae", "m2_smiley-2-1")
		scr_option("Nevermind", "close")
		break;
		
		case "m4_smiley-3":
		scr_text("Early in the morning as the first shift was deployed, a member of The Beating Hearts ambushed the sole patroller.")
		scr_text("Fear not, we have deployed more safety bots to this area and will find those responsible. Keep an eye out for suspicious activity!")
		scr_option("Ok", "close")
		break;
		
		
		case "dismantled":
		scr_text("*Theres still good parts on this guy")
		scr_option("Take", "dismantled-take")
		scr_option("Leave", "close")
		break;
		
		case "dismantled-take":
		obj_controller.headTaken = true
		array_push(obj_controller.item_sprites, spr_HUD_head)
		destroy_textbox()
		break;
		
		case "m4_tony":
		scr_text("Bad news. Aint got nothing to work on today.")
		scr_option("What?", "m4_tony-1")
		break;
		
		case "m4_tony-1":
		scr_text("No client, no serivce. No service, no payment. Sorry pal.")
		scr_option("I need the money...", "m4_tony-1-1")
		break;
		
		case "m4_tony-1-1":
		scr_text("Unless you have your own junk to work on, you're outta luck my friend.")
		scr_option("hmm...", "outside")
		break;
		
		case "m4_tony-head":
		scr_text("You got your own junk to work on? Better hope its worth something")
		scr_option("...", "workroom")
		break;
		
		case "n4_tony":
		temp = [];
		for (i=0; i< array_length(obj_controller.item_sprites); i++){
			if obj_controller.item_sprites[i] != spr_HUD_head {
				array_push(temp, obj_controller.item_sprites[i])	
			}
		}
		obj_controller.item_sprites = temp
		if obj_controller.workSuccess {
			scr_text("That junk was a gold mine, Heres a little bonus.")
			obj_controller.money += 300
		} else {
			scr_text("I'm not paying you to come in and break things. Get outta here.")
		}
		scr_goto("outside")
		break;
		
		
		case "n4_lucy":
		scr_text("Hey Oli, I want you to meet Ian and Christina")
		scr_option("Hello", "n4_lucy-1")
		scr_option("Who are these people?", "n4_lucy-1")
		break;
		
		case "n4_lucy-1":
		scr_text("They're part of The Beating Hearts.")
		scr_option("Oh wow", "n4_lucy-1-1")
		scr_option("Oh no", "n4_lucy-1-2")
		break;
		
		case "n4_lucy-1-1":
		global.apprehensive = false;
		destroy_textbox()
		break;
		
		case "n4_lucy-1-2":
		global.apprehensive = true;
		destroy_textbox()
		break;
		
		case "tbh":
		if global.apprehensive {
			scr_start("tbh_app")
		} else {
			scr_start("tbh_greet")
		}
		break;
		
		case "tbh_greet":
		scr_text("It's nice to meet you Oli.")
		scr_option("Did you guys take out the power?", "n4_lucy-1-1-1")
		scr_option("Did you guys dismantle that bot?", "n4_lucy-1-1-2")
		break;
		
		case "tbh_app":
		scr_text("Don't worry, most of what you've heard isn't true.")
		scr_option("Did you guys take out the power?", "n4_lucy-1-1-1")
		scr_option("Did you guys dismantle that bot?", "n4_lucy-1-1-2")
		break;
		
		case "n4_lucy-1-1-1":
		scr_text("Not us, but that was The Beating Hearts, yes.")
		scr_text("It was part of a bigger effort to get endangered people out of the city.")
		scr_option("Where do you take them?", "n4_lucy-1-1-1-1")
		break;
		
		case "n4_lucy-1-1-2":
		if global.apprehensive {
			scr_text("Ok yeah maybe some things were in fact true-")
		} else {
			scr_text("Yes that was us.")	
		}
		scr_text("We're trying to keep The Order scattered to help get endangered people out of the city.")
		scr_option("Where do you take them?", "n4_lucy-1-1-1-1")
		break;
		
		case "n4_lucy-1-1-1-1":
		scr_text("Wherever we can manage. Safe houses, friend's places. We do what we can to help.")
		scr_option("Anyway you could help me meet my rent?", "n4_lucy-1-1-1-1-1")
		scr_option("Is there any room for me and my son?", "n4_lucy-1-1-1-1-2")
		break;
		
		case "n4_lucy-1-1-1-1-1":
		scr_text("Unfortunately no. We live off of hope and favors. Favors like that of your friend, Dr. Menga.")
		scr_option("Is there anywhere for me and my son?", "n4_lucy-1-1-1-1-2")
		break;
		
		case "n4_lucy-1-1-1-1-2":
		scr_text("Right now we can only take those in danger, anyone who currently has a target on their back.")
		scr_option("Well, what if I put a target on my back?", "n4_lucy-1-1-1-1-2-1")
		scr_option("We're about to be kicked out...", "n4_lucy-1-1-1-1-2-1-1")
		break;
		
		case "n4_lucy-1-1-1-1-2-1":
		scr_text("Hmm...")
		scr_text("Have you given thought about maybe joining The Beating Hearts yourself? You've got the spirit.")
		scr_option("I'm listening...", "n4_lucy-1-1-1-1-2-1-1")
		break;
		
		case "n4_lucy-1-1-1-1-2-1-1":
		scr_text("How about this. You do us a favor and we'll make sure you and your son are on the next bus out. Deal?")
		scr_option("What's the favor?", "n4_lucy-1-1-1-1-2-1-1-1")
		break;
		
		case "n4_lucy-1-1-1-1-2-1-1-1":
		scr_text("You're a mechanic, yes? We need to study a cpu from those weird similing helper bots.")
		scr_text("They're not as simple as the defense bots. They're made from... organic computing material. Or whatever they call it now.")
		scr_text("It takes a trained hand to get it out without breaking it.")
		scr_option("Ok... Deal.", "n4_lucy-1-1-1-1-2-1-1-1-1")
		break;
		
		case "n4_lucy-1-1-1-1-2-1-1-1-1":
		scr_text("You'll want a wrench from Sae to make getting into the back panel a little easier.")
		scr_text("Extract it in the morning and meet Lucy at her spot. Good luck.")
		break;
		
		
		//we live off of favors like your friend Dr.Menga
		
		case "n4_lucy_negative":
		break;
		
		#endregion
		
		
		#region DAY 5
		
		case "m5_sid":
		if obj_controller.sidFollowing {
			destroy_textbox()	
		} else {
			scr_text("I finished my drawing for Dr. Menga! Could you give it to her?")
			scr_option("How about we both go!", "m5_sid-1")
			scr_option("I'm sure she'll come around...", "m5_sid-2")
		}
		break;
		
		case "m5_sid-2":
		scr_text("Aw, ok")
		break;
		
		case "m5_sid-1":
		scr_text("Really? Yay!")
		obj_controller.sidFollowing = true;
		break;
		
		
		case "m5_smiley":
		scr_text("Hello! Is there anything we can do for you?")
		scr_option("I saw something in the Alley! (Attempt to take out CPU)", "m5_smiley-1")
		scr_option("I have someone to report", "m5_smiley-2") //TODO ADD CHRISTINA AND IAN
		scr_option("Goodbye.", "close")
		break;
		
		case "m5_smiley-2":
		scr_text("We appreciate your duty reporting suspicious activity. Who would you like to report?")
		scr_option("The girl selling flowers", "m2_smiley-2-1")
		scr_option("A lady named Sae", "m2_smiley-2-1")
		scr_option("They're named Christina and Ian", "m2_smiley-2-1")
		scr_option("Nevermind", "close")
		break;
		
		case "m5_smiley-1":
		obj_controller.smileyTurned = true;
		destroy_textbox()
		break;
		
		case "m5_smiley_fail":
		scr_text("HALT. I have detected you tampering with my shell, you are under arrest by order of The Order.")
		scr_goto("ENDING - ARREST")
		break;
		
		case "m5_smiley_success":
		scr_text("*After carefully extracting the CPU, the Smiley goes still.")
		break;
		
		
		
		case "m5_lucy":
		if obj_controller.sidFollowing and obj_controller.smileyDeactivated {
			scr_text("Ready to go? Got your kid and the CPU? Lets go.")
			scr_goto("ENDING - TBH")
		} else {
			scr_text("Well c'mon and get Sid and the CPU so we can get outta here!")
		}
		break;
		
		
		
		case "m5_tony":
		scr_text("Hello there Oli.")
		scr_text("We were hoping you would come in today.")
		scr_option("Who are you?", "m5_tony-1")
		scr_option("Where is Tony?", "m5_tony-2")
		break;
		
		case "m5_tony-1":
		scr_text("I am Jolly, an Order representative.")
		scr_goto("m5_tony-2")
		break;
		
		case "m5_tony-2":
		scr_text("Tony was found with stolen property. He has been dismissed. The Order will be running Tony's now.")
		scr_option("What does The Order need a cheap mechanic shop for?", "m5_tony-2-1")
		scr_option("What should I do?", "m5_tony-2-2")
		break;
		
		case "m5_tony-2-2":
		scr_text("With your expertise with breaking down machines, we want your assistance with the break down of organic computing material.")
		scr_option("organic computing material?", "m5_tony-2-1-1")
		break;
		
		case "m5_tony-2-1":
		scr_text("The Order has recently acquired a large surplus of organic computing material. Locations like this are perfect for extraction!")
		scr_option("organic computing material?", "m5_tony-2-1-1")
		break;
		
		case "m5_tony-2-1-1":
		scr_text("Why thats our lovely term for the brain matter we are repurpousing! And you will get to help!")
		scr_option("What?! Absolutely not.", "m5_tony-2-1-1-1")
		scr_option("...How much is the pay?", "m5_tony-2-1-1-1-2")
		break;
		
		case "m5_tony-2-1-1-1":
		scr_text("Oh what a shame... Well, I sure hope you and that cute boy Sid can figure out another way to pay that rent by tonight...")
		scr_option("Goodbye", "m5_tony-2-1-1-1-1")
		scr_option("...How much is the pay?", "m5_tony-2-1-1-1-2")
		break;
		
		case "m5_tony-2-1-1-1-2":
		scr_text("I'm sure you will be more than pleased.")
		scr_option("Ok...", "workroom")
		scr_option("Goodbye", "m5_tony-2-1-1-1-1")
		break;
		
		case "m5_tony-2-1-1-1-1":
		room_goto(rm_outside)
		break;
		
		case "n5_tony":
		if obj_controller.workSuccess {
			scr_text("Oh bravo! Enjoy your compensation.")
			obj_controller.money += 2500
		} else {
			scr_text("That was a tough one, but you will get the hang of it! Here is compensation for your time.")
			obj_controller.money += 1000
		}
		scr_goto("outside")
		break;
		
		#endregion
		
		
		#region ENDINGS
		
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
		break;
		
		
		
		case "ENDING - LOSS":
			obj_controller.ending = 0
			fadeout = instance_create_depth(0,0,-9999, obj_fade)
			fadeout.target_room = rm_loss
		break;
		
		case "ENDING - ARREST":
			obj_controller.ending = 1
			fadeout = instance_create_depth(0,0,-9999, obj_fade)
			fadeout.target_room = rm_loss
		break;
		
		case "ENDING - TBH":
			obj_controller.ending = 2
			fadeout = instance_create_depth(0,0,-9999, obj_fade)
			fadeout.target_room = rm_loss
		break;
		
		case "ENDING - RICH":
			obj_controller.ending = 4
			fadeout = instance_create_depth(0,0,-9999, obj_fade)
			fadeout.target_room = rm_loss
		break;
		
		case "ENDING - BROKE":
			obj_controller.ending = 3
			fadeout = instance_create_depth(0,0,-9999, obj_fade)
			fadeout.target_room = rm_loss
		break;
		
		#endregion
	}
}