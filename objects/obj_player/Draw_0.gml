draw_set_alpha(.15);
draw_set_colour(make_colour_rgb(63, 82, 78));
draw_ellipse(x - 9, y - 3, x + 9, y + 1, false);
draw_set_colour(c_white);
draw_set_alpha(respawn_flash > 0 ? .65 + .35 * sin(respawn_flash) : 1);
draw_sprite_ext(sprite_index, image_index, round(x), round(y), facing, 1, 0, c_white, 1);
draw_set_alpha(1);
