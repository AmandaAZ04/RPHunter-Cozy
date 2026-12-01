/// Utilidades compartidas. Todo el progreso permanece en el equipo del jugador.
function cozy_has_firefly(_key) {
    return variable_struct_exists(global.fireflies, _key);
}

function cozy_notify(_message, _seconds = 4) {
    global.notice = _message;
    global.notice_time = _seconds * 60;
}

function cozy_save() {
    ini_open("rphunter_cozy_save.ini");
    ini_write_string("progreso", "luces_b64", base64_encode(json_stringify(global.fireflies)));
    ini_write_real("progreso", "cantidad", global.firefly_count);
    ini_write_real("progreso", "descanso_x", global.check_x);
    ini_write_real("progreso", "descanso_y", global.check_y);
    ini_write_real("progreso", "doble_salto", global.double_jump);
    ini_write_real("progreso", "santuario", global.restored);
    for (var _i = 1; _i < 5; _i++) ini_write_real("talentos", "don_" + string(_i), global.skills[_i]);
    ini_close();
}

function cozy_spark(_x, _y, _colour, _count = 12) {
    var _world = instance_find(obj_world, 0);
    for (var _i = 0; _i < _count; _i++) {
        array_push(_world.particles, {
            x: _x, y: _y, vx: random_range(-1.4, 1.4),
            vy: random_range(-2.3, -.4), life: 45,
            colour: _colour
        });
    }
}

function cozy_panel(_x, _y, _w, _h, _opacity = .96) {
    draw_set_alpha(_opacity * .13);
    draw_set_colour(make_colour_rgb(98, 76, 88));
    draw_roundrect_ext(_x, _y + 6, _x + _w, _y + _h + 6, 17, 17, false);
    draw_set_alpha(_opacity);
    draw_set_colour(make_colour_rgb(255, 248, 235));
    draw_roundrect_ext(_x, _y, _x + _w, _y + _h, 17, 17, false);
    draw_set_colour(make_colour_rgb(226, 204, 192));
    draw_roundrect_ext(_x, _y, _x + _w, _y + _h, 17, 17, true);
    draw_set_alpha(_opacity * .8);
    draw_set_colour(make_colour_rgb(255, 254, 246));
    draw_roundrect_ext(_x + 3, _y + 3, _x + _w - 3, _y + _h - 3, 14, 14, true);
    draw_set_alpha(1);
}

function cozy_interact(_p) {
    var _elder = instance_nearest(_p.x, _p.y, obj_elder);
    if (point_distance(_p.x, _p.y, _elder.x, _elder.y) < 65) {
        global.dialog = "ELIA · GUARDIANA DE LA ALDEA\nEl bosque guarda luz incluso en los días grises. Ya puedes dar un doble salto: pulsa Espacio otra vez en el aire.\nAbre tus habilidades con H. La luz que recojas hará crecer tus talentos.\nReúne 8 luciérnagas y llévalas al santuario de las ruinas.";
        global.paused = true;
        return;
    }
    var _altar = instance_nearest(_p.x, _p.y, obj_checkpoint);
    if (point_distance(_p.x, _p.y, _altar.x, _altar.y) < 65) {
        global.check_x = _altar.x;
        global.check_y = _altar.y;
        global.health = cozy_max_health();
        var _new = !global.double_jump;
        global.double_jump = true;
        cozy_save();
        audio_play_sound(snd_rest, 1, false);
        cozy_spark(_altar.x, _altar.y - 36, make_colour_rgb(183, 215, 164), 25);
        cozy_notify(_new ? "Doble salto despertado. Pulsa ESPACIO de nuevo en el aire." : "Un respiro entre hojas. Progreso guardado y corazones recuperados.", 6);
        return;
    }
    var _sanctuary = instance_nearest(_p.x, _p.y, obj_sanctuary);
    if (point_distance(_p.x, _p.y, _sanctuary.x, _sanctuary.y) < 70) {
        if (global.firefly_count < 8) {
            cozy_notify("El santuario necesita 8 luciérnagas. Aún faltan " + string(8 - global.firefly_count) + ".", 5);
        } else {
            global.restored = true;
            global.ending = true;
            global.paused = true;
            cozy_save();
            audio_play_sound(snd_rest, 1, false);
            cozy_spark(_sanctuary.x, _sanctuary.y - 40, make_colour_rgb(245, 205, 168), 50);
        }
    }
}


/// Texto medido dentro de una caja: ajusta líneas, anchura y altura antes de dibujar.
function cozy_text(_text, _x, _y, _w, _h, _font, _colour, _align = fa_left) {
    draw_set_font(_font);
    draw_set_halign(_align);
    draw_set_valign(fa_top);
    draw_set_colour(_colour);
    var _scale = 1;
    var _wrap = _w;
    var _tw = 0;
    var _th = 0;
    repeat (50) {
        _wrap = max(1, _w / _scale);
        _tw = string_width_ext(_text, -1, _wrap) * _scale;
        _th = string_height_ext(_text, -1, _wrap) * _scale;
        if (_tw <= _w + .1 && _th <= _h + .1) break;
        _scale *= .94;
    }
    var _anchor = _align == fa_center ? _x + _w / 2 : (_align == fa_right ? _x + _w : _x);
    draw_text_ext_transformed(_anchor, _y, _text, -1, _wrap, _scale, _scale, 0);
    if (global.ui_diagnostics) {
        var _world = instance_find(obj_world, 0);
        array_push(_world.text_checks, { text: _text, width: _tw, height: _th,
            box_width: _w, box_height: _h, scale: _scale,
            fits: _tw <= _w + 1 && _th <= _h + 1 });
    }
    draw_set_halign(fa_left);
}

function cozy_hover(_r) {
    return point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0),
        _r.x, _r.y, _r.x + _r.w, _r.y + _r.h);
}

function cozy_icon(_kind, _x, _y, _size, _colour) {
    draw_set_colour(_colour);
    var _r = _size / 2;
    switch (_kind) {
        case "play": draw_triangle(_x - _r * .5, _y - _r, _x - _r * .5, _y + _r, _x + _r, _y, false); break;
        case "heart":
            draw_circle(_x - _r * .4, _y - _r * .25, _r * .58, false);
            draw_circle(_x + _r * .4, _y - _r * .25, _r * .58, false);
            draw_triangle(_x - _r, _y - _r * .05, _x + _r, _y - _r * .05, _x, _y + _r, false); break;
        case "music":
            draw_line_width(_x + 3, _y - _r, _x + 3, _y + _r * .5, 2);
            draw_line_width(_x + 3, _y - _r, _x + _r, _y - _r * .5, 3);
            draw_ellipse(_x - _r * .5, _y + _r * .1, _x + 4, _y + _r, false); break;
        case "back":
            draw_line_width(_x + _r, _y, _x - _r, _y, 2);
            draw_line_width(_x - _r, _y, _x - 1, _y - _r * .65, 2);
            draw_line_width(_x - _r, _y, _x - 1, _y + _r * .65, 2); break;
        case "pause":
            draw_roundrect(_x - 7, _y - 9, _x - 2, _y + 9, false);
            draw_roundrect(_x + 2, _y - 9, _x + 7, _y + 9, false); break;
        case "wing":
            for (var _f = 0; _f < 3; _f++) {
                draw_line_width(_x, _y + 7 - _f * 3, _x - _r + _f * 2, _y - _r + _f * 2, 3);
                draw_line_width(_x, _y + 7 - _f * 3, _x + _r - _f * 2, _y - _r + _f * 2, 3);
            } break;
        case "leaf":
            draw_ellipse(_x - _r, _y - _r * .7, _x + _r, _y + _r * .7, false);
            draw_set_colour(make_colour_rgb(247, 243, 218));
            draw_line(_x - _r * .65, _y + _r * .3, _x + _r * .65, _y - _r * .3); break;
        case "map":
            draw_roundrect(_x - _r, _y - _r, _x + _r, _y + _r, true);
            draw_line(_x - 3, _y - _r, _x - 3, _y + _r);
            draw_line(_x + 3, _y - _r, _x + 3, _y + _r); break;
        default:
            for (var _p = 0; _p < 5; _p++) {
                draw_circle(_x + lengthdir_x(_r * .6, _p * 72), _y + lengthdir_y(_r * .6, _p * 72), _r * .45, false);
            }
            draw_set_colour(make_colour_rgb(249, 224, 170));
            draw_circle(_x, _y, _r * .34, false); break;
    }
}

function cozy_button(_r, _label, _style = 1, _icon = "flower") {
    var _hover = cozy_hover(_r);
    var _down = _hover && mouse_check_button(mb_left);
    var _offset = _down ? 3 : 0;
    var _fill = _style == 0 ? make_colour_rgb(184, 119, 146) : (_style == 2 ? make_colour_rgb(122, 157, 133) : make_colour_rgb(249, 234, 220));
    var _border = _style == 0 ? make_colour_rgb(154, 94, 120) : make_colour_rgb(210, 185, 172);
    if (_hover) _fill = merge_colour(_fill, make_colour_rgb(255, 246, 228), .18);
    var _ink = _style == 1 ? make_colour_rgb(103, 86, 99) : make_colour_rgb(255, 252, 240);
    draw_set_alpha(.25);
    draw_set_colour(_border);
    draw_roundrect_ext(_r.x, _r.y + 5, _r.x + _r.w, _r.y + _r.h + 5, 13, 13, false);
    draw_set_alpha(1);
    draw_set_colour(_fill);
    draw_roundrect_ext(_r.x, _r.y + _offset, _r.x + _r.w, _r.y + _r.h + _offset, 13, 13, false);
    draw_set_colour(_border);
    draw_roundrect_ext(_r.x, _r.y + _offset, _r.x + _r.w, _r.y + _r.h + _offset, 13, 13, true);
    draw_set_alpha(.35);
    draw_set_colour(c_white);
    draw_line(_r.x + 15, _r.y + 3 + _offset, _r.x + _r.w - 15, _r.y + 3 + _offset);
    draw_set_alpha(1);
    cozy_icon(_icon, _r.x + 27, _r.y + _r.h / 2 + _offset, 17, _ink);
    var _world = instance_find(obj_world, 0);
    cozy_text(_label, _r.x + 50, _r.y + (_r.h - 27) / 2 + _offset, _r.w - 67, 29, _world.font_button, _ink, fa_center);
}

function cozy_max_health() { return global.skills[3] ? 4 : 3; }
function cozy_skill_spent() {
    var _spent = 0;
    for (var _i = 1; _i < 5; _i++) if (global.skills[_i]) _spent += global.skill_costs[_i];
    return _spent;
}
function cozy_skill_points() { return max(0, global.firefly_count - cozy_skill_spent()); }
function cozy_skill_ready(_id) { return _id != 4 || (global.skills[1] && global.skills[2]); }

function cozy_buy_skill(_id) {
    if (_id <= 0 || _id >= 5 || global.skills[_id]) return false;
    if (!cozy_skill_ready(_id)) { cozy_notify("Primero aprende Paso ligero y Salto de pétalos.", 4); return false; }
    if (cozy_skill_points() < global.skill_costs[_id]) { cozy_notify("Recoge más luciérnagas para hacer crecer este talento.", 4); return false; }
    global.skills[_id] = true;
    if (_id == 3) global.health = cozy_max_health();
    cozy_save();
    audio_play_sound(snd_rest, 1, false);
    cozy_notify("Un nuevo brote: " + global.skill_names[_id] + ".", 4);
    return true;
}

function cozy_open_skills() {
    global.skills_return_paused = global.paused;
    global.skills_open = true;
    global.paused = true;
}
function cozy_close_skills() {
    global.skills_open = false;
    global.paused = global.skills_return_paused;
}

function cozy_skill_card(_id, _r) {
    var _world = instance_find(obj_world, 0);
    var _owned = global.skills[_id];
    var _ready = cozy_skill_ready(_id);
    var _ink = make_colour_rgb(83, 76, 87);
    var _sage = make_colour_rgb(103, 143, 115);
    var _rose = make_colour_rgb(178, 115, 139);
    cozy_panel(_r.x, _r.y, _r.w, _r.h);
    if (cozy_hover(_r) && !_owned) {
        draw_set_colour(_rose);
        draw_roundrect_ext(_r.x - 1, _r.y - 1, _r.x + _r.w + 1, _r.y + _r.h + 1, 17, 17, true);
    }
    draw_set_colour(_owned ? make_colour_rgb(224, 234, 206) : make_colour_rgb(244, 221, 223));
    draw_circle(_r.x + 28, _r.y + 27, 17, false);
    cozy_icon(global.skill_icons[_id], _r.x + 28, _r.y + 27, 19, _owned ? _sage : _rose);
    cozy_text(global.skill_names[_id], _r.x + 53, _r.y + 13, _r.w - 66, 28, _world.font_button, _ink);
    cozy_text(global.skill_descriptions[_id], _r.x + 17, _r.y + 51, _r.w - 34, _r.h - 87, _world.font_small, make_colour_rgb(123, 114, 124));
    var _label = _owned ? (_id == 0 ? "Siempre contigo" : "Aprendida") : (!_ready ? "Requiere Paso + Pétalos" : (cozy_skill_points() < global.skill_costs[_id] ? "Faltan " + string(global.skill_costs[_id] - cozy_skill_points()) + " luces" : "Aprender · " + string(global.skill_costs[_id]) + " luces"));
    var _badge = _owned ? make_colour_rgb(229, 237, 216) : make_colour_rgb(247, 227, 224);
    draw_set_colour(_badge);
    draw_roundrect(_r.x + 13, _r.y + _r.h - 30, _r.x + _r.w - 13, _r.y + _r.h - 8, false);
    cozy_text(_label, _r.x + 18, _r.y + _r.h - 29, _r.w - 36, 21, _world.font_small, _owned ? _sage : _rose, fa_center);
}
