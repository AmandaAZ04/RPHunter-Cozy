var _bob = sin(phase) * 3;
draw_set_alpha(.08);
draw_set_colour(make_colour_rgb(255, 227, 158));
draw_circle(x, y - 10 + _bob, 13, false);
draw_set_alpha(1);
draw_set_colour(c_white);
draw_sprite(spr_firefly, 0, x, y + _bob);
