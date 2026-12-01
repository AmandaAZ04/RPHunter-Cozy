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

function cozy_panel(_x, _y, _w, _h, _opacity = .94) {
    draw_set_alpha(_opacity * .12);
    draw_set_colour(make_colour_rgb(64, 53, 72));
    draw_roundrect(_x, _y + 5, _x + _w, _y + _h + 5, false);
    draw_set_alpha(_opacity);
    draw_set_colour(make_colour_rgb(255, 247, 232));
    draw_roundrect(_x, _y, _x + _w, _y + _h, false);
    draw_set_alpha(_opacity * .8);
    draw_set_colour(make_colour_rgb(214, 193, 183));
    draw_roundrect(_x, _y, _x + _w, _y + _h, true);
    draw_set_alpha(1);
}

function cozy_interact(_p) {
    var _elder = instance_nearest(_p.x, _p.y, obj_elder);
    if (point_distance(_p.x, _p.y, _elder.x, _elder.y) < 65) {
        global.dialog = "ELIA · GUARDIANA DE LA ALDEA\nEl bosque guarda luz incluso en los días grises.\nDescansa en el altar verde para despertar tu doble salto.\nReúne 8 luciérnagas y llévalas al santuario de las ruinas.";
        global.paused = true;
        return;
    }
    var _altar = instance_nearest(_p.x, _p.y, obj_checkpoint);
    if (point_distance(_p.x, _p.y, _altar.x, _altar.y) < 65) {
        global.check_x = _altar.x;
        global.check_y = _altar.y;
        global.health = 3;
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
