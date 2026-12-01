var _ink = make_colour_rgb(79, 71, 87);
var _muted = make_colour_rgb(125, 117, 128);
var _rose = make_colour_rgb(178, 116, 140);
var _green = make_colour_rgb(93, 133, 115);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

if (!global.started) {
    draw_set_colour(make_colour_rgb(73, 78, 89));
    draw_set_alpha(.15);
    draw_rectangle(0, 0, 1280, 720, false);
    draw_set_alpha(1);
    cozy_panel(52, 110, 674, 514, .97);
    draw_set_font(font_small);
    draw_set_colour(_rose);
    draw_text(88, 144, "PEQUEÑAS AVENTURAS, GRANDES DESCUBRIMIENTOS");
    draw_set_font(font_title);
    draw_set_colour(_ink);
    draw_text(85, 181, "RPHunter Cozy");
    draw_set_font(font_heading);
    draw_set_colour(_green);
    draw_text(88, 249, "El bosque de las luciérnagas");
    draw_set_font(font_body);
    draw_set_colour(_muted);
    draw_text_ext(88, 312, "Una aldea entre flores. Un bosque que espera su luz.\nExplora a tu ritmo, salta entre las copas y devuelve\nel brillo a un antiguo santuario.", 29, 588);
    draw_set_colour(_ink);
    draw_text(88, 422, "A / D o flechas   ·   Moverse");
    draw_text(88, 453, "ESPACIO   ·   Saltar      E   ·   Hablar / descansar");
    draw_set_colour(_rose);
    draw_roundrect(88, 514, 475, 568, false);
    draw_set_colour(make_colour_rgb(255, 249, 235));
    draw_set_font(font_body);
    draw_text(111, 527, global.firefly_count > 0 || global.double_jump ? "ENTER  ·  Volver al bosque" : "ENTER  ·  Comenzar la aventura");
    draw_set_font(font_small);
    draw_set_colour(_muted);
    draw_text(88, 587, "Prototipo original de plataformas · Guardado local · V: música");
    exit;
}

cozy_panel(24, 20, 286, 91);
draw_set_font(font_small);
draw_set_colour(_rose);
draw_text(43, 32, "R P H U N T E R   C O Z Y");
draw_set_font(font_body);
draw_set_colour(_ink);
draw_text(43, 57, "Luciérnagas  " + string(global.firefly_count) + " / 12");
draw_set_colour(_muted);
draw_set_font(font_small);
draw_text(43, 84, global.restored ? "Santuario restaurado" : "Reúne 8 para devolver la luz");

cozy_panel(1050, 20, 206, 91);
draw_set_font(font_small);
draw_set_colour(_muted);
draw_text(1068, 32, "UN RESPIRO ENTRE HOJAS");
draw_set_colour(_rose);
for (var _h = 0; _h < 3; _h++) {
    draw_set_alpha(_h < global.health ? 1 : .25);
    var _hx = 1084 + _h * 34;
    draw_circle(_hx - 4, 70, 6, false);
    draw_circle(_hx + 4, 70, 6, false);
    draw_triangle(_hx - 10, 71, _hx + 10, 71, _hx, 85, false);
}
draw_set_alpha(1);

var _p = instance_find(obj_player, 0);
var _region = _p.x < 900 ? "ALDEA FLORAL" : (_p.x < 2160 ? "BOSQUE DE SEDA" : "RUINAS DEL ALBA");
cozy_panel(487, 23, 306, 43, .86);
draw_set_halign(fa_center);
draw_set_font(font_small);
draw_set_colour(_green);
draw_text(640, 34, _region);
draw_set_halign(fa_left);

cozy_panel(24, 658, 1232, 43, .91);
draw_set_font(font_small);
draw_set_colour(_muted);
draw_text(43, 670, "A D / flechas: mover    ESPACIO: saltar    E: interactuar    M: mapa    ESC: pausa    R: volver al descanso    V: música");

if (global.notice_time > 0) {
    cozy_panel(180, 575, 920, 59, min(1, global.notice_time / 20) * .96);
    draw_set_halign(fa_center);
    draw_set_font(font_body);
    draw_set_colour(_ink);
    draw_text(640, 591, global.notice);
    draw_set_halign(fa_left);
}

// Una única indicación contextual, para mantener despejado el escenario.
if (!global.paused) {
    var _near = instance_nearest(_p.x, _p.y, obj_checkpoint);
    var _npc = instance_nearest(_p.x, _p.y, obj_elder);
    var _end = instance_nearest(_p.x, _p.y, obj_sanctuary);
    var _label = "";
    var _tx = _p.x;
    if (point_distance(_p.x, _p.y, _near.x, _near.y) < 65) _label = "E · Descansar y guardar";
    if (point_distance(_p.x, _p.y, _npc.x, _npc.y) < 65) _label = "E · Hablar con Elia";
    if (point_distance(_p.x, _p.y, _end.x, _end.y) < 70) _label = "E · Devolver la luz";
    if (_label != "") {
        var _sx = clamp((_tx - camera_get_view_x(cam)) * 2, 150, 1130);
        cozy_panel(_sx - 140, 122, 280, 39, .91);
        draw_set_halign(fa_center);
        draw_set_font(font_small);
        draw_set_colour(_green);
        draw_text(_sx, 131, _label);
        draw_set_halign(fa_left);
    }
}

if (global.paused) {
    draw_set_colour(make_colour_rgb(62, 60, 77));
    draw_set_alpha(.3);
    draw_rectangle(0, 0, 1280, 720, false);
    draw_set_alpha(1);
    cozy_panel(270, 153, 740, 414, .98);
    draw_set_font(font_heading);
    draw_set_colour(_ink);
    draw_set_halign(fa_center);
    if (global.ending) {
        draw_set_colour(_green);
        draw_text(640, 193, "El bosque vuelve a brillar");
        draw_set_font(font_body);
        draw_set_colour(_muted);
        draw_text_ext(640, 264, "A veces, una pequeña luz basta para empezar de nuevo.\nHas restaurado el santuario y cuidado del bosque.\nGracias por recorrer este pequeño mundo.", 31, 660);
        draw_set_colour(_rose);
        draw_text(640, 408, string(global.firefly_count) + " de 12 luciérnagas encontradas");
        draw_text(640, 484, "ENTER · Seguir explorando");
    } else if (global.dialog != "") {
        draw_set_halign(fa_left);
        draw_set_font(font_body);
        draw_set_colour(_ink);
        draw_text_ext(310, 203, global.dialog, 47, 660);
        draw_set_font(font_small);
        draw_set_colour(_rose);
        draw_text(310, 509, "E / ENTER · Volver al sendero");
    } else if (global.map_open) {
        draw_text(640, 190, "Un pequeño mundo por descubrir");
        draw_set_font(font_small);
        draw_set_colour(_muted);
        draw_text(640, 245, "ALDEA FLORAL          BOSQUE DE SEDA          RUINAS DEL ALBA");
        draw_set_colour(make_colour_rgb(189, 180, 174));
        draw_line_width(390, 330, 890, 330, 4);
        for (var _m = 0; _m < 3; _m++) {
            draw_set_colour(visited[_m] ? make_colour_rgb(151, 181, 154) : make_colour_rgb(213, 208, 198));
            draw_circle(390 + _m * 250, 330, 24, false);
        }
        draw_set_colour(_rose);
        draw_circle(390 + clamp(_p.x / 3200, 0, 1) * 500, 330, 7, false);
        draw_set_font(font_body);
        draw_set_colour(_ink);
        draw_text(640, 399, global.double_jump ? "Doble salto despertado" : "Busca un altar verde para despertar el doble salto");
        draw_set_colour(_muted);
        draw_text(640, 487, "M / TAB / ESC · Regresar");
    } else {
        draw_text(640, 193, "Tómate un respiro");
        draw_set_font(font_body);
        draw_set_colour(_muted);
        draw_text(640, 260, "Tu aventura puede esperar un momento.");
        draw_text(640, 311, "ESPACIO: salto de altura variable");
        draw_text(640, 346, "Con el don del altar: pulsa otra vez para doble salto");
        draw_text(640, 381, "E: conversar, descansar y restaurar el santuario");
        draw_text(640, 416, "El progreso se guarda al recoger luz y al descansar.");
        draw_set_colour(_rose);
        draw_text(640, 494, "ESC · Regresar al bosque");
    }
    draw_set_halign(fa_left);
}
draw_set_alpha(1);
draw_set_colour(c_white);
