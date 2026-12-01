draw_set_colour(global.restored ? make_colour_rgb(252, 220, 160) : make_colour_rgb(223, 199, 226));
draw_set_alpha(.1 + .04 * sin(current_time * .002));
draw_circle(x, y - 52, global.restored ? 36 : 24, false);
draw_set_alpha(1);
draw_set_colour(c_white);
draw_self();
