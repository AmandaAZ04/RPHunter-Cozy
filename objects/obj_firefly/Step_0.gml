phase += .045;
if (!global.started || global.paused) exit;
var _player = instance_find(obj_player, 0);
if (point_distance(x, y - 5, _player.x, _player.y - 17) < (global.skills[4] ? 45 : 23)) {
    variable_struct_set(global.fireflies, seed_key, true);
    global.firefly_count++;
    audio_play_sound(snd_collect, 2, false);
    cozy_spark(x, y - 6, make_colour_rgb(250, 218, 145), 14);
    cozy_save();
    if (global.firefly_count == 8) cozy_notify("Ocho pequeñas luces. El santuario de las ruinas te espera.", 6);
    if (global.firefly_count == 12) cozy_notify("¡Encontraste las 12 luciérnagas del bosque!", 6);
    instance_destroy();
}
