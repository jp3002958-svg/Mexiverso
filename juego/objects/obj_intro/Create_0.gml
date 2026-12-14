mx_controls_init();
// Original Mexiverso loading-style splash. The spinner is not a measured percentage.
game_set_speed(60,gamespeed_fps);view_enabled=false;
if(!variable_global_exists("mx_display_started")){window_set_fullscreen(true);global.mx_display_started=true;}
display_set_gui_size(960,540);gpu_set_texfilter(false);
window_set_caption("Mexiverso - Preparando aventura");
load_time=0;load_duration=4.0;leaving=false;leave_time=0;
