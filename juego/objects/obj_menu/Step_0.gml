if(mx_touch_visible())rects=[[360,250,600,308],[360,316,600,374],[360,382,600,440],[360,448,600,506]];
if(mx_key_pressed(vk_f8)){room_goto(rm_visor_animaciones);exit;}
menu_clock+=1;
var _mx=device_mouse_x_to_gui(0);var _my=device_mouse_y_to_gui(0);var _moved=abs(_mx-last_mx)+abs(_my-last_my)>1;
last_mx=_mx;last_my=_my;
var _click=device_mouse_check_button_pressed(0,mb_left);var _enter=mx_key_pressed(vk_enter)||mx_key_pressed(vk_space);
if(mx_key_pressed(vk_f11)) {if(!mx_mobile())window_set_fullscreen(!window_get_fullscreen());mx_settings_save();}
if(page==0) {
 if(mx_key_pressed(vk_down)||mx_key_pressed(ord("S"))) {selected=(selected+1) mod 4;}
 if(mx_key_pressed(vk_up)||mx_key_pressed(ord("W"))) {selected=(selected+3) mod 4;}
 var _hover=-1;for(var _i=0;_i<4;++_i) {var _r=rects[_i];if(point_in_rectangle(_mx,_my,_r[0],_r[1],_r[2],_r[3])) _hover=_i;}
 if(_moved && _hover>=0) selected=_hover;
 if(_click && _hover>=0) activate_item(_hover);else if(_enter) activate_item(selected);
} else {
 if(mx_key_pressed(vk_escape)||mx_key_pressed(vk_backspace)) {page=0;exit;}
 var _count=(page==1||page==5)?4:(page==4?3:(page==3?2:1));
 if(mx_key_pressed(vk_down)) sub_selected=(sub_selected+1) mod _count;
 if(mx_key_pressed(vk_up)) sub_selected=(sub_selected+_count-1) mod _count;
 var _hover=-1;
 for(var _i=0;_i<_count;++_i) {var _yy=(page==2 ? 440 : 280)+_i*55;if(point_in_rectangle(_mx,_my,280,_yy,680,_yy+50)) _hover=_i;}
 if(_moved&&_hover>=0)sub_selected=_hover;
 if((_click&&_hover>=0)||_enter) {
  var _act=_click ? _hover : sub_selected;
  if(page==1) {if(_act==0)if(!mx_mobile())window_set_fullscreen(!window_get_fullscreen());if(_act==1)global.mx_help=!global.mx_help;if(_act==2)mx_difficulty_set((mx_difficulty()+1) mod 3);if(_act==3)page=0;mx_settings_save();}
  else if(page==4) {if(_act==0 && has_save) {global.mx_resume=true;page=5;sub_selected=mx_difficulty();} if(_act==1) {page=3;sub_selected=1;}if(_act==2)page=0;}
  else if(page==5){if(_act<3){mx_difficulty_set(_act);if(!global.mx_resume){global.mx_carry_coins=0;global.mx_carry_mariachi=false;}room_goto(global.mx_resume?mx_saved_room():Room1);}else page=0;}
  else if(page==3) {if(_act==0) {global.mx_resume=false;page=5;sub_selected=mx_difficulty();} else page=0;}
  else page=0;
 }
}



