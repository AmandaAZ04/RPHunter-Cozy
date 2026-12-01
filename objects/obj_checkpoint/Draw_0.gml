draw_set_colour(make_colour_rgb(219, 235, 188));
draw_set_alpha(.09 + .035 * sin(current_time * .002));
draw_circle(x, y - 52, 24, false);
draw_set_alpha(1);
draw_set_colour(c_white);
draw_self();
