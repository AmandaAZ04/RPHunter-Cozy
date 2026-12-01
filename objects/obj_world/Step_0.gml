clock++;
if (global.notice_time > 0) global.notice_time--;
var _click = mouse_check_button_pressed(mb_left);
var _music_click = false;

if (global.skills_open) {
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("H")) || (_click && cozy_hover(ui_back))) cozy_close_skills();
    else {
        for (var _i = 1; _i < 5; _i++) {
            if ((_click && cozy_hover(ui_skill_nodes[_i])) || keyboard_check_pressed(ord("0") + _i)) cozy_buy_skill(_i);
        }
    }
} else if (global.help_open) {
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_enter) || (_click && cozy_hover(ui_back))) {
        global.help_open = false;
        global.paused = global.help_return_paused;
    }
} else if (!global.started) {
    if (keyboard_check_pressed(vk_enter) || (_click && cozy_hover(ui_start))) {
        global.started = true;
        global.paused = false;
        cozy_notify("Espacio dos veces: doble salto. H: árbol de habilidades. E: hablar y descansar.", 6);
    } else if (keyboard_check_pressed(ord("H")) || (_click && cozy_hover(ui_title_skills))) cozy_open_skills();
    else if (_click && cozy_hover(ui_title_help)) { global.help_return_paused = false; global.help_open = true; global.paused = true; }
    _music_click = _click && cozy_hover(ui_title_music);
} else if (global.ending) {
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_escape) || (_click && cozy_hover(ui_end_back))) {
        global.ending = false;
        global.paused = false;
        cozy_notify("El bosque vuelve a respirar. Puedes buscar las 12 luciérnagas.", 6);
    }
} else if (global.dialog != "") {
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("E")) || (_click && cozy_hover(ui_dialog_back))) {
        global.dialog = "";
        global.paused = false;
    }
} else if (global.map_open) {
    if (keyboard_check_pressed(ord("M")) || keyboard_check_pressed(vk_tab) || keyboard_check_pressed(vk_escape) || (_click && cozy_hover(ui_map_back))) {
        global.map_open = false;
        global.paused = false;
    }
} else if (global.paused) {
    if (keyboard_check_pressed(vk_escape) || keyboard_check_pressed(vk_enter) || (_click && cozy_hover(ui_resume))) global.paused = false;
    else if (keyboard_check_pressed(ord("H")) || (_click && cozy_hover(ui_pause_skills))) cozy_open_skills();
    else if (_click && cozy_hover(ui_pause_map)) global.map_open = true;
    else if (_click && cozy_hover(ui_pause_help)) { global.help_return_paused = true; global.help_open = true; }
    _music_click = _click && cozy_hover(ui_pause_music);
} else {
    if (keyboard_check_pressed(ord("H")) || (_click && cozy_hover(ui_hud_skills))) cozy_open_skills();
    else if (keyboard_check_pressed(vk_escape) || (_click && cozy_hover(ui_hud_pause))) global.paused = true;
    else if (keyboard_check_pressed(ord("M")) || keyboard_check_pressed(vk_tab) || (_click && cozy_hover(ui_hud_map))) { global.map_open = true; global.paused = true; }
    else if (keyboard_check_pressed(ord("E"))) {
        var _p = instance_find(obj_player, 0);
        if (instance_exists(_p)) cozy_interact(_p);
    }
}

if (keyboard_check_pressed(ord("V")) || _music_click) {
    global.music_on = !global.music_on;
    if (global.music_on) audio_resume_sound(music_voice);
    else audio_pause_sound(music_voice);
}

var _player = instance_find(obj_player, 0);
if (instance_exists(_player)) {
    var _target = clamp(_player.x - 288, 0, room_width - 640);
    camera_x = lerp(camera_x, _target, .09);
    camera_set_view_pos(cam, round(camera_x), 0);
    visited[clamp(floor(_player.x / 1066), 0, 2)] = true;
}
for (var _i = array_length(particles) - 1; _i >= 0; _i--) {
    particles[_i].x += particles[_i].vx;
    particles[_i].y += particles[_i].vy;
    particles[_i].vy += .025;
    particles[_i].life--;
    if (particles[_i].life <= 0) array_delete(particles, _i, 1);
}
