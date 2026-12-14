mx_controls_init();
game_set_speed(60,gamespeed_fps);view_enabled=false;display_set_gui_size(960,540);if(!mx_mobile())window_set_size(960,540);surface_resize(application_surface,960,540);window_set_caption("Mexiverso - Menu principal");gpu_set_texfilter(false);
if(!variable_global_exists("mx_settings_loaded")) {ini_open("mexiverso_config.ini");global.mx_help=ini_read_real("pantalla","ayuda",1);var _full=ini_read_real("pantalla","completa",0);ini_close();if(!variable_global_exists("mx_display_started"))window_set_fullscreen(true);global.mx_settings_loaded=true;}
global.mx_resume=false;has_save=!is_undefined(mx_load_session());page=0;selected=0;sub_selected=0;menu_clock=0;
labels=["JUGAR","OPCIONES","CREDITOS","SALIR"];
rects=[[401.9138755980861, 260.8085106382979, 561.5311004784689, 303.3191489361702], [401.9138755980861, 311.36170212765956, 561.5311004784689, 344.6808510638298], [401.9138755980861, 352.72340425531917, 561.5311004784689, 386.6170212765957], [401.9138755980861, 395.2340425531915, 561.5311004784689, 428.5531914893617]];
last_mx=device_mouse_x_to_gui(0);last_my=device_mouse_y_to_gui(0);
activate_item=function(_i) {
 switch(_i) {
 case 0: if(has_save) {page=4;sub_selected=0;} else {global.mx_resume=false;page=5;sub_selected=mx_difficulty();} break;
 case 1: page=1;sub_selected=0;break;
 case 2: page=2;sub_selected=0;break;
 case 3: game_end();break;
 }
};

if(mx_touch_visible())rects=[[360,250,600,308],[360,316,600,374],[360,382,600,440],[360,448,600,506]];
