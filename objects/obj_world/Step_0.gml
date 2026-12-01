clock++;
if (global.notice_time > 0) global.notice_time--;

if (keyboard_check_pressed(ord("V"))) {
    global.music_on = !global.music_on;
    if (global.music_on) audio_resume_sound(music_voice);
    else audio_pause_sound(music_voice);
}

if (!global.started) {
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
        global.started = true;
        cozy_notify("Habla con Elia con E. Los altares verdes guardan tu progreso.", 6);
    }
} else if (global.ending) {
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_escape)) {
        global.ending = false;
        global.paused = false;
        cozy_notify("El bosque vuelve a respirar. Puedes buscar las 12 luciérnagas.", 6);
    }
} else if (global.dialog != "") {
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("E"))) {
        global.dialog = "";
        global.paused = false;
    }
} else {
    if (keyboard_check_pressed(vk_escape)) {
        global.paused = !global.paused;
        global.map_open = false;
    }
    if (keyboard_check_pressed(ord("M")) || keyboard_check_pressed(vk_tab)) {
        global.map_open = !global.map_open;
        global.paused = global.map_open;
    }
    if (!global.paused && keyboard_check_pressed(ord("E"))) {
        var _p = instance_find(obj_player, 0);
        if (instance_exists(_p)) cozy_interact(_p);
    }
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
