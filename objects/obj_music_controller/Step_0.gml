switch room{
	
	case rm_start:
	if !audio_is_playing(cityDaysnd) {
		cityDaysnd = audio_play_sound(snd_city_day, 50, true, outsidegain, random_range(0,220))
	}
	audio_stop_sound(indoorsnd)
	audio_stop_sound(cityNightsnd)
	break;
	
	case rm_loss:
	if !audio_is_playing(cityNightsnd){
		cityNightsnd = audio_play_sound(snd_city_night, 50, true, outsidegain, random_range(0,170))
	} else {
		audio_sound_gain(cityNightsnd, outsidegain, 1000)
	}
	audio_stop_sound(indoorsnd)
	audio_stop_sound(cityNightsnd)
	break;
	
	case rm_house:
	
	if obj_controller.night {
		
		audio_stop_sound(cityDaysnd)
		
		if !audio_is_playing(indoorsnd){
			indoorsnd = audio_play_sound(snd_vent_background, 50, true, ventgain, random_range(0,40))
		}
		
		if !audio_is_playing(cityNightsnd){
			cityNightsnd = audio_play_sound(snd_city_night, 50, true, roomgain, random_range(0,170))
		} else {
			audio_sound_gain(cityNightsnd, roomgain, 1000)
		}
		
	} else {
		
		if !audio_is_playing(cityDaysnd) {
			cityDaysnd = audio_play_sound(snd_city_day, 50, true, roomgain, random_range(0,220))
		} else {
			audio_sound_gain(cityDaysnd, roomgain, 1000)	
		}
		
		if !audio_is_playing(indoorsnd){
			indoorsnd = audio_play_sound(snd_vent_background, 50, true, ventgain, random_range(0,40))
		}
		
		audio_stop_sound(cityNightsnd)
		break;
		
	}
	break;
	
	case rm_outside:
	if obj_controller.night {
		
		audio_stop_sound(cityDaysnd)
		audio_stop_sound(indoorsnd)
		
		if !audio_is_playing(cityNightsnd){
			cityNightsnd = audio_play_sound(snd_city_night, 50, true, outsidegain, random_range(0,170))
		} else {
			audio_sound_gain(cityNightsnd, outsidegain, 1000)
		}
		
	} else {
		
		if !audio_is_playing(cityDaysnd) {
			cityDaysnd = audio_play_sound(snd_city_day, 50, true, outsidegain, random_range(0,220))
		} else {
			audio_sound_gain(cityDaysnd, outsidegain, 1000)	
		}
		
		audio_stop_sound(indoorsnd)
		audio_stop_sound(cityNightsnd)
		
		break;
		
	}
	break;
	
	case rm_work:
		audio_stop_sound(cityDaysnd)
		
		if !audio_is_playing(indoorsnd){
			indoorsnd = audio_play_sound(snd_vent_background, 50, true, ventgain, random_range(0,40))
		}
		
		audio_stop_sound(cityNightsnd)
		
		break;
	
	
	
}