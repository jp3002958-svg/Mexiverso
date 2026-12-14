if(variable_global_exists("mx_paused") && global.mx_paused)exit;
if(global.mx_ep_active){mx_epilogue_update();exit;}
mx_audio_update();
mx_charro_voice_update();
mx_charro_voice_duck();
global.arena_intro=max(0,global.arena_intro-1);
if(mx_key_pressed(ord("M"))) global.mx_map=!global.mx_map;


if(mx_key_pressed(vk_f11)) {if(!mx_mobile())window_set_fullscreen(!window_get_fullscreen());mx_settings_save();}
art_clock+=1; global.dialog_timer=max(0,global.dialog_timer-1);
if(!charro_intro)mx_camera_update();

if(global.mx_map && mx_key_pressed(ord("B")))global.mx_map_boss=!global.mx_map_boss;

