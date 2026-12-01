// La posición del personaje se mide en sus pies. Máscara fija para las animaciones.
x = global.check_x;
y = global.check_y;
mask_index = spr_hero_idle;
hsp = 0;
vsp = 0;
walk_speed = 2.65;
gravity_force = .32;
jump_speed = -6.7;
facing = 1;
coyote = 0;
jump_buffer = 0;
air_jump_used = false;
anim_clock = 0;
image_speed = 0;
depth = 0;
respawn_flash = 0;
