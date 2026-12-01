var _cx = camera_get_view_x(cam);
draw_sprite(spr_bg_village, 0, _cx, 0);
var _forest_blend = clamp((_cx - 500) / 350, 0, 1);
var _ruin_blend = clamp((_cx - 1710) / 450, 0, 1);
draw_set_alpha(_forest_blend);
draw_sprite(spr_bg_forest, 0, _cx, 0);
draw_set_alpha(_ruin_blend);
draw_sprite(spr_bg_ruins, 0, _cx, 0);
draw_set_alpha(1);

// Agua tranquila en los tres pequeños huecos del sendero.
for (var _gap = 0; _gap < 3; _gap++) {
    var _gx = [768, 1440, 2144][_gap];
    draw_set_colour(make_colour_rgb(139, 179, 176));
    draw_rectangle(_gx, 336, _gx + 64, 360, false);
    draw_set_colour(make_colour_rgb(205, 225, 210));
    for (var _j = 0; _j < 4; _j++) {
        var _wx = _gx + ((_j * 19 + clock * .12) mod 60);
        draw_line(_wx, 340 + _j * 5, _wx + 7, 340 + _j * 5);
    }
}

// Motas ambientales discretas y reproducibles, sin sistemas externos.
for (var _n = 0; _n < 22; _n++) {
    var _px = _cx + ((_n * 83 + clock * .12) mod 654) - 7;
    var _py = 60 + ((_n * 37) mod 235) + sin(clock * .018 + _n) * 6;
    draw_set_alpha(.25 + .2 * sin(clock * .035 + _n));
    draw_set_colour(make_colour_rgb(255, 245, 208));
    draw_rectangle(_px, _py, _px + 1, _py + 1, false);
}
draw_set_alpha(1);
for (var _i = 0; _i < array_length(particles); _i++) {
    var _s = particles[_i];
    draw_set_alpha(_s.life / 45);
    draw_set_colour(_s.colour);
    draw_rectangle(_s.x, _s.y, _s.x + 1, _s.y + 1, false);
}
draw_set_alpha(1);
draw_set_colour(c_white);
