anim_clock++;
if (respawn_flash > 0) respawn_flash--;
if (!global.started || global.paused) exit;

walk_speed = global.skills[1] ? 3.25 : 2.65;
jump_speed = global.skills[2] ? -7.6 : -6.7;
var _move = (keyboard_check(ord("D")) || keyboard_check(vk_right))
          - (keyboard_check(ord("A")) || keyboard_check(vk_left));
var _grounded = place_meeting(x, y + 1, obj_solid);
if (_grounded) {
    coyote = 7;
    air_jump_used = false;
} else {
    coyote = max(0, coyote - 1);
}

if (keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_up) || keyboard_check_pressed(ord("W"))) jump_buffer = 7;
else jump_buffer = max(0, jump_buffer - 1);

hsp = lerp(hsp, _move * walk_speed, _grounded ? .3 : .18);
if (abs(hsp) < .04) hsp = 0;
if (_move != 0) facing = sign(_move);

vsp = min(vsp + gravity_force, 8);
if (jump_buffer > 0 && (coyote > 0 || (global.double_jump && !air_jump_used))) {
    if (coyote <= 0) {
        air_jump_used = true;
        cozy_spark(x, y - 8, make_colour_rgb(203, 217, 171), 12);
    }
    vsp = jump_speed;
    coyote = 0;
    jump_buffer = 0;
    audio_play_sound(snd_jump, 1, false);
}
if (vsp < -2.7 && !(keyboard_check(vk_space) || keyboard_check(vk_up) || keyboard_check(ord("W")))) vsp = -2.7;

// Resolución por ejes. Los bucles tienen un límite para evitar bloqueos.
if (place_meeting(x + hsp, y, obj_solid)) {
    var _safety = 0;
    while (!place_meeting(x + sign(hsp), y, obj_solid) && _safety < 12) {
        x += sign(hsp);
        _safety++;
    }
    hsp = 0;
}
x = clamp(x + hsp, 12, room_width - 12);
if (place_meeting(x, y + vsp, obj_solid)) {
    var _safety_y = 0;
    while (!place_meeting(x, y + sign(vsp), obj_solid) && _safety_y < 16) {
        y += sign(vsp);
        _safety_y++;
    }
    vsp = 0;
}
y += vsp;

if (y > room_height + 30 || keyboard_check_pressed(ord("R"))) {
    if (y > room_height + 30) global.health = max(1, global.health - 1);
    x = global.check_x;
    y = global.check_y;
    hsp = 0;
    vsp = 0;
    respawn_flash = 70;
    cozy_notify("De vuelta al último descanso. Tu luz sigue contigo.", 4);
}

if (!_grounded) sprite_index = spr_hero_jump;
else if (abs(hsp) > .2) sprite_index = spr_hero_walk;
else sprite_index = spr_hero_idle;
image_index = floor(anim_clock / (abs(hsp) > .2 ? 8 : 22)) mod sprite_get_number(sprite_index);
