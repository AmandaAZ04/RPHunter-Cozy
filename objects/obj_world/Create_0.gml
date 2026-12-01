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
global.double_jump = true;
global.skills = [true, false, false, false, false];
global.skill_costs = [0, 2, 2, 2, 3];
global.skill_names = ["Doble salto", "Paso ligero", "Salto de pétalos", "Corazón del bosque", "Abrazo de luz"];
global.skill_descriptions = ["Espacio, y otra vez en el aire.", "Camina un 23% más rápido.", "Tus dos saltos llegan más alto.", "Un corazón extra para explorar.", "Recoge luciérnagas desde más lejos."];
global.skill_icons = ["wing", "leaf", "wing", "heart", "flower"];
global.skills_open = false;
global.skills_return_paused = false;
global.help_open = false;
global.help_return_paused = false;
global.ui_diagnostics = false;
text_checks = [];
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
    global.double_jump = true; // El doble salto básico está disponible también en partidas anteriores.
    for (var _i = 1; _i < 5; _i++) global.skills[_i] = ini_read_real("talentos", "don_" + string(_i), 0) == 1;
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

global.health = cozy_max_health();
font_button = font_add("Arial", 18, true, false, 32, 255);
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

// Los botones dibujados y sus zonas de clic comparten exactamente las mismas medidas.
ui_start = {x:100,y:412,w:568,h:60};
ui_title_skills = {x:100,y:490,w:274,h:49};
ui_title_help = {x:394,y:490,w:274,h:49};
ui_title_music = {x:100,y:556,w:568,h:44};
ui_back = {x:964,y:620,w:220,h:42};
ui_skill_nodes = [
    {x:512,y:168,w:256,h:106},
    {x:112,y:326,w:288,h:132},
    {x:496,y:326,w:288,h:132},
    {x:880,y:326,w:288,h:132},
    {x:496,y:494,w:288,h:128}
];
ui_resume = {x:340,y:284,w:600,h:58};
ui_pause_skills = {x:340,y:362,w:288,h:54};
ui_pause_map = {x:652,y:362,w:288,h:54};
ui_pause_help = {x:340,y:436,w:288,h:54};
ui_pause_music = {x:652,y:436,w:288,h:54};
ui_map_back = {x:502,y:503,w:276,h:48};
ui_dialog_back = {x:502,y:516,w:276,h:48};
ui_end_back = {x:466,y:504,w:348,h:52};
ui_hud_skills = {x:24,y:656,w:180,h:44};
ui_hud_map = {x:222,y:656,w:150,h:44};
ui_hud_pause = {x:1100,y:656,w:156,h:44};
