draw_set_color(c_gray)
draw_rectangle(bar_x, bar_y, bar_x+bar_width, bar_y +bar_height, false)

draw_set_color(c_lime)
draw_rectangle(bar_x + (bar_width * safezone_start), bar_y, bar_x + bar_width * safezone_end, bar_y + bar_height, false)

line_x = bar_x + bar_width * line_pos
draw_set_color(c_red)
draw_line_width(line_x, bar_y-5, line_x, bar_y + bar_height + 5, 3)