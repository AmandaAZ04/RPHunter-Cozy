// Interfaz a 1280 x 720. Cada texto usa una caja medida y cada botón admite clic.
text_checks = [];
var _ink = make_colour_rgb(83, 74, 87);
var _muted = make_colour_rgb(132, 117, 126);
var _rose = make_colour_rgb(181, 116, 142);
var _sage = make_colour_rgb(105, 142, 118);
var _p = instance_find(obj_player, 0);
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

if (global.skills_open || global.help_open) {
    draw_set_colour(make_colour_rgb(96, 83, 97));
    draw_set_alpha(.28);
    draw_rectangle(0, 0, 1280, 720, false);
    draw_set_alpha(1);
    cozy_panel(56, 40, 1168, 640, .99);
    if (global.skills_open) {
        cozy_text("Un jardín de talentos", 96, 67, 730, 43, font_heading, _ink);
        cozy_text("Cada luciérnaga ayuda a crecer. Elige una tarjeta para aprender su don.", 96, 115, 780, 30, font_body, _muted);
        cozy_panel(960, 67, 224, 62);
        cozy_text("LUZ DISPONIBLE", 981, 77, 182, 19, font_small, _rose, fa_center);
        cozy_text(string(cozy_skill_points()) + " brotes", 981, 98, 182, 26, font_button, _sage, fa_center);
        draw_set_colour(make_colour_rgb(183, 204, 171));
        draw_line_width(640, 274, 640, 300, 4);
        draw_line_width(256, 300, 1024, 300, 4);
        for (var _n = 0; _n < 3; _n++) draw_line_width(256 + _n * 384, 300, 256 + _n * 384, 326, 4);
        draw_line_width(256, 458, 256, 478, 3);
        draw_line_width(256, 478, 640, 478, 3);
        draw_line_width(640, 458, 640, 494, 3);
        for (var _n = 0; _n < 5; _n++) cozy_skill_card(_n, ui_skill_nodes[_n]);
        cozy_text(global.notice_time > 0 ? global.notice : "La luz usada en talentos sigue contando para el santuario. Teclas 1-4: aprender.", 100, 634, 825, 29, font_small, _muted);
    } else {
        cozy_icon("flower", 110, 100, 35, _rose);
        cozy_text("Un sendero a tu ritmo", 150, 75, 950, 45, font_heading, _ink);
        cozy_text("Pequeña guía para empezar", 150, 126, 950, 35, font_body, _sage);
        var _keys = ["A / D o flechas", "Espacio", "Espacio otra vez", "E", "H", "M / Tab", "R", "Esc / V"];
        var _actions = ["Camina entre casas, flores y árboles.", "Salta; mantén la tecla para subir más.", "Da tu doble salto mientras estás en el aire.", "Habla, descansa, guarda o activa el santuario.", "Abre el árbol y aprende nuevas habilidades.", "Consulta el mapa del bosque.", "Vuelve al último punto de descanso.", "Pausa la aventura / activa o silencia la música."];
        for (var _n = 0; _n < 8; _n++) {
            var _yy = 193 + _n * 46;
            cozy_text(_keys[_n], 116, _yy, 250, 32, font_button, _rose);
            cozy_text(_actions[_n], 400, _yy, 744, 34, font_body, _ink);
        }
        cozy_text("Objetivo: lleva 8 luciérnagas al santuario de las ruinas. Los altares verdes guardan tu descanso.", 116, 576, 1028, 32, font_body, _muted);
    }
    cozy_button(ui_back, "Volver", 2, "back");
    exit;
}

if (!global.started) {
    draw_set_colour(make_colour_rgb(116, 94, 104));
    draw_set_alpha(.13);
    draw_rectangle(0, 0, 1280, 720, false);
    draw_set_alpha(1);
    cozy_panel(64, 70, 640, 576, .98);
    cozy_icon("flower", 112, 113, 25, _rose);
    cozy_text("UN PEQUEÑO REFUGIO ENTRE HOJAS", 141, 104, 520, 24, font_small, _rose);
    cozy_text("RPHunter Cozy", 99, 151, 570, 73, font_title, _ink);
    cozy_text("El bosque de las luciérnagas", 100, 233, 568, 47, font_heading, _sage);
    cozy_text("Explora una aldea entre flores, salta entre las copas y devuelve la luz al bosque. Sin prisas: cada pequeño descubrimiento cuenta.", 100, 298, 568, 85, font_body, _muted);
    cozy_button(ui_start, global.firefly_count > 0 ? "Continuar la aventura" : "Comenzar la aventura", 0, "play");
    cozy_button(ui_title_skills, "Habilidades", 1, "leaf");
    cozy_button(ui_title_help, "Cómo jugar", 1, "flower");
    cozy_button(ui_title_music, global.music_on ? "Música suave · activada" : "Música · desactivada", 1, "music");
    cozy_text("ENTER: jugar   ·   Doble salto desde el inicio   ·   Guardado local", 100, 615, 568, 21, font_small, _muted, fa_center);
    draw_set_colour(make_colour_rgb(255, 241, 218));
    draw_set_alpha(.75);
    draw_circle(975, 283, 91, false);
    draw_set_alpha(1);
    draw_sprite_ext(spr_hero_idle, floor(clock / 25) mod 4, 975, 332, 4, 4, 0, c_white, 1);
    cozy_icon("flower", 887, 337, 28, _rose);
    cozy_icon("leaf", 1060, 236, 24, _sage);
    cozy_panel(796, 389, 360, 91, .92);
    cozy_text("Un pequeño refugio.\nUn bosque por descubrir.", 818, 405, 316, 61, font_body, _sage, fa_center);
    exit;
}

cozy_panel(24, 20, 300, 94);
cozy_icon("flower", 49, 45, 18, _rose);
cozy_text("RPHUNTER COZY", 69, 33, 235, 22, font_small, _rose);
cozy_text("Luciérnagas  " + string(global.firefly_count) + " / 12", 43, 60, 261, 27, font_body, _ink);
cozy_text(global.restored ? "Santuario restaurado" : "8 pequeñas luces para el santuario", 43, 87, 261, 20, font_small, _muted);
cozy_panel(1032, 20, 224, 94);
cozy_text("CORAZONES DEL BOSQUE", 1048, 32, 192, 21, font_small, _muted, fa_center);
for (var _h = 0; _h < cozy_max_health(); _h++) {
    draw_set_alpha(_h < global.health ? 1 : .22);
    cozy_icon("heart", 1070 + _h * 43, 80, 21, _rose);
}
draw_set_alpha(1);
var _region = _p.x < 900 ? "ALDEA FLORAL" : (_p.x < 2160 ? "BOSQUE DE SEDA" : "RUINAS DEL ALBA");
cozy_panel(468, 23, 344, 48, .91);
cozy_text(_region, 487, 38, 306, 22, font_small, _sage, fa_center);
cozy_button(ui_hud_skills, "Talentos", 1, "leaf");
cozy_button(ui_hud_map, "Mapa", 1, "map");
cozy_button(ui_hud_pause, "Pausa", 1, "pause");
cozy_panel(390, 656, 692, 44, .93);
cozy_text("A / D: mover   ·   Espacio × 2: doble salto   ·   E: interactuar", 408, 668, 656, 25, font_small, _muted, fa_center);

if (global.notice_time > 0 && !global.paused) {
    cozy_panel(168, 566, 944, 66, .96);
    cozy_text(global.notice, 191, 580, 898, 41, font_body, _ink, fa_center);
}
if (!global.paused) {
    var _near = instance_nearest(_p.x, _p.y, obj_checkpoint);
    var _npc = instance_nearest(_p.x, _p.y, obj_elder);
    var _end = instance_nearest(_p.x, _p.y, obj_sanctuary);
    var _label = "";
    if (point_distance(_p.x, _p.y, _near.x, _near.y) < 65) _label = "E · Descansar y guardar";
    if (point_distance(_p.x, _p.y, _npc.x, _npc.y) < 65) _label = "E · Hablar con Elia";
    if (point_distance(_p.x, _p.y, _end.x, _end.y) < 70) _label = "E · Devolver la luz";
    if (_label != "") {
        var _sx = clamp((_p.x - camera_get_view_x(cam)) * 2, 168, 1112);
        cozy_panel(_sx - 152, 133, 304, 44, .95);
        cozy_text(_label, _sx - 138, 145, 276, 25, font_small, _sage, fa_center);
    }
}

if (global.paused) {
    draw_set_colour(make_colour_rgb(91, 79, 96));
    draw_set_alpha(.29);
    draw_rectangle(0, 0, 1280, 720, false);
    draw_set_alpha(1);
    if (global.ending) {
        cozy_panel(254, 145, 772, 446, .99);
        cozy_icon("flower", 640, 197, 42, _rose);
        cozy_text("El bosque vuelve a brillar", 294, 242, 692, 49, font_heading, _sage, fa_center);
        cozy_text("A veces, una pequeña luz basta para empezar de nuevo.\nHas restaurado el santuario y cuidado del bosque.\nGracias por recorrer este pequeño mundo.", 306, 310, 668, 111, font_body, _muted, fa_center);
        cozy_text(string(global.firefly_count) + " de 12 luciérnagas encontradas", 306, 449, 668, 31, font_button, _rose, fa_center);
        cozy_button(ui_end_back, "Seguir explorando", 2, "play");
    } else if (global.dialog != "") {
        cozy_panel(254, 145, 772, 452, .99);
        cozy_icon("flower", 298, 181, 23, _rose);
        cozy_text("Una charla entre flores", 329, 165, 647, 43, font_heading, _sage);
        cozy_text(global.dialog, 296, 239, 688, 245, font_body, _ink);
        cozy_button(ui_dialog_back, "Volver al sendero", 2, "back");
    } else if (global.map_open) {
        cozy_panel(254, 145, 772, 450, .99);
        cozy_text("Nuestro pequeño bosque", 290, 181, 700, 48, font_heading, _sage, fa_center);
        var _names = ["Aldea Floral", "Bosque de Seda", "Ruinas del Alba"];
        draw_set_colour(make_colour_rgb(189, 204, 175));
        draw_line_width(390, 330, 890, 330, 4);
        for (var _m = 0; _m < 3; _m++) {
            draw_set_colour(visited[_m] ? make_colour_rgb(170, 194, 153) : make_colour_rgb(226, 220, 203));
            draw_circle(390 + _m * 250, 330, 30, false);
            cozy_text(_names[_m], 300 + _m * 250, 263, 180, 36, font_button, _ink, fa_center);
        }
        draw_set_colour(_rose);
        draw_circle(390 + clamp(_p.x / 3200, 0, 1) * 500, 330, 8, false);
        cozy_text("Sigue las pequeñas luces hasta el santuario.\nEl doble salto te acompaña desde el primer paso.", 302, 406, 676, 66, font_body, _muted, fa_center);
        cozy_button(ui_map_back, "Volver al bosque", 2, "back");
    } else {
        cozy_panel(300, 138, 680, 415, .99);
        cozy_icon("flower", 640, 177, 27, _rose);
        cozy_text("Tómate un respiro", 340, 209, 600, 49, font_heading, _sage, fa_center);
        cozy_button(ui_resume, "Seguir explorando", 0, "play");
        cozy_button(ui_pause_skills, "Habilidades", 1, "leaf");
        cozy_button(ui_pause_map, "Mapa del bosque", 1, "map");
        cozy_button(ui_pause_help, "Cómo jugar", 1, "flower");
        cozy_button(ui_pause_music, global.music_on ? "Silenciar música" : "Activar música", 1, "music");
        cozy_text("ESC: regresar · Tu aventura puede esperar un momento.", 340, 514, 600, 24, font_small, _muted, fa_center);
    }
}
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_colour(c_white);
