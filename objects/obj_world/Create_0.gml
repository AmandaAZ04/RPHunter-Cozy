// Cámara y presentación: píxel nítido a 640 x 360, interfaz a 1280 x 720.
global.started = false;
global.paused = false;
global.map_open = false;
global.ending = false;
global.dialog = "";
global.notice = "";
global.notice_time = 0;
global.health = 3;
global.fireflies = {};
global.firefly_count = 0;
global.double_jump = false;
global.restored = false;
global.check_x = 128;
global.check_y = 304;
global.music_on = true;
particles = [];
clock = 0;
camera_x = 0;
visited = [true, false, false];

// Carga defensiva: un archivo ausente o dañado empieza una partida limpia.
if (file_exists("rphunter_cozy_save.ini")) {
    ini_open("rphunter_cozy_save.ini");
    var _saved = base64_decode(ini_read_string("progreso", "luces_b64", "e30="));
    global.check_x = clamp(ini_read_real("progreso", "descanso_x", 128), 24, 3176);
    global.check_y = clamp(ini_read_real("progreso", "descanso_y", 304), 40, 304);
    global.double_jump = ini_read_real("progreso", "doble_salto", 0) == 1;
    global.restored = ini_read_real("progreso", "santuario", 0) == 1;
    ini_close();
    try {
        var _flags = json_parse(_saved);
        if (is_struct(_flags)) {
            global.fireflies = _flags;
            global.firefly_count = min(12, array_length(variable_struct_get_names(_flags)));
        }
    } catch (_error) {
        global.fireflies = {};
        global.firefly_count = 0;
    }
}

font_small = font_add("Arial", 14, false, false, 32, 255);
font_body = font_add("Arial", 18, false, false, 32, 255);
font_heading = font_add("Arial", 28, true, false, 32, 255);
font_title = font_add("Georgia", 46, false, false, 32, 255);
display_set_gui_size(1280, 720);
window_set_size(1280, 720);
window_set_caption("RPHunter Cozy · El bosque de las luciérnagas");
gpu_set_texfilter(false);
view_enabled = true;
view_visible[0] = true;
cam = view_camera[0];
camera_set_view_size(cam, 640, 360);
music_voice = audio_play_sound(snd_garden, 0, true);
