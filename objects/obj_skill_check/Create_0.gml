bar_width = 300
bar_height = 50
padding = 16

bar_x = display_get_gui_width() / 2 - bar_width / 2
bar_y = padding



active = true

line_pos = 0
line_speed = 0.015;
line_direction = 1;

safezone_start = random_range(0.1,0.7)
safezone_width = random_range (0.1,0.2)
safezone_end = safezone_start + safezone_width;