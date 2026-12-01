var _w = round(sprite_get_width(sprite_index) * image_xscale);
var _h = round(sprite_get_height(sprite_index) * image_yscale);
draw_set_colour(make_colour_rgb(197, 160, 128));
draw_rectangle(x, y, x + _w - 1, y + _h - 1, false);
for (var _tx = 0; _tx < _w; _tx += 32) {
    var _frame = (floor(x / 32) + floor(_tx / 32)) mod 3;
    draw_sprite_part(spr_ground, _frame, 0, 0, min(32, _w - _tx), min(32, _h), x + _tx, y);
    for (var _ty = 32; _ty < _h; _ty += 20) {
        draw_sprite_part(spr_ground, _frame, 0, 12, min(32, _w - _tx), min(20, _h - _ty), x + _tx, y + _ty);
    }
}
draw_set_colour(c_white);
