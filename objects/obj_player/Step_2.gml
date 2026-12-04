
cam = view_camera[0]
cam_w = camera_get_view_width(view_camera[0]);

player_centered_pos = x - cam_w *0.5

cam_x = clamp(player_centered_pos, 0, room_width - cam_w);

new_x = lerp(camera_get_view_x(cam), cam_x, 0.1)

camera_set_view_pos(view_camera[0], new_x, 0)




/**
halfViewWitdth = camera_get_view_width(view_camera[0]) /2;


cam_x = clamp(x - halfViewWitdth, 0, room_width - camera_get_view_width(view_camera[0]))
show_debug_message(x - halfViewWitdth);
show_debug_message(room_width - camera_get_view_width(view_camera[0]))

camera_set_view_pos(view_camera[0], cam_x, 0)
*/