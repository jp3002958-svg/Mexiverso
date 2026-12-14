var _dt=min(delta_time/1000000,0.1);load_time+=_dt;
if(mx_key_pressed(vk_f11))if(!mx_mobile())window_set_fullscreen(!window_get_fullscreen());
if(load_time>=load_duration || (load_time>0.5 && (mx_key_pressed(vk_enter)||mx_key_pressed(vk_space)||mx_key_pressed(vk_escape)||device_mouse_check_button_pressed(0,mb_left))))leaving=true;
if(leaving){leave_time+=_dt;if(leave_time>=0.35){room_goto(rm_menu);exit;}}
