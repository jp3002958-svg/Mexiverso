/// Multitouch input in the same 960x540 GUI coordinates used for drawing.
function mx_mobile(){return os_type==os_android || os_type==os_ios;}
function mx_touch_visible(){return mx_mobile() || (variable_global_exists("mx_touch_preview") && global.mx_touch_preview);}
function mx_controls_init(){
 if(!variable_global_exists("mx_touch_down")){global.mx_touch_down=array_create(256,false);global.mx_touch_pressed=array_create(256,false);global.mx_paused=false;global.mx_touch_preview=false;}
 if(!instance_exists(obj_touch))instance_create_depth(0,0,-1000,obj_touch);
}
function mx_key_down(_key){return keyboard_check(_key) || (variable_global_exists("mx_touch_down") && _key>=0 && _key<256 && global.mx_touch_down[_key]);}
function mx_key_pressed(_key){if(variable_global_exists("mx_catchup") && global.mx_catchup)return false;return keyboard_check_pressed(_key) || (variable_global_exists("mx_touch_pressed") && _key>=0 && _key<256 && global.mx_touch_pressed[_key]);}
function mx_touch_button(_x,_y,_w,_h,_key,_label){return [_x,_y,_x+_w,_y+_h,_key,_label];}
function mx_touch_buttons(){
 if(!instance_exists(obj_world))return [];
 if(global.mx_paused)return [mx_touch_button(300,210,360,60,1,"CONTINUAR"),mx_touch_button(300,286,360,60,2,"GUARDAR Y MENU")];
 if(global.mx_ep_active)return [mx_touch_button(30,455,180,60,ord("A"),"PAUSA"),mx_touch_button(650,455,130,60,vk_escape,"OMITIR"),mx_touch_button(798,455,132,60,vk_enter,"SEGUIR")];
 var _p=instance_find(obj_player,0);
 if(instance_exists(_p) && (_p.hp<=0 || global.won))return [mx_touch_button(300,390,360,64,ord("R"),"REINTENTAR"),mx_touch_button(862,18,72,44,vk_escape,"PAUSA")];
 var _a=[mx_touch_button(862,18,72,44,vk_escape,"PAUSA"),mx_touch_button(780,18,72,44,ord("M"),"MAPA"),mx_touch_button(698,18,72,44,ord("V"),"MUSICA")];
 if(global.mx_map){array_push(_a,mx_touch_button(750,98,180,56,ord("B"),"VER JEFES"));return _a;}
 if(obj_world.charro_intro){array_push(_a,mx_touch_button(390,112,180,56,vk_enter,"OMITIR"));return _a;}
 array_push(_a,mx_touch_button(26,418,69,74,ord("A"),"IZQ"));
 array_push(_a,mx_touch_button(167,418,69,74,ord("D"),"DER"));
 array_push(_a,mx_touch_button(97,373,68,68,ord("W"),"SUBIR"));
 array_push(_a,mx_touch_button(97,449,68,68,ord("S"),"BAJAR"));
 array_push(_a,mx_touch_button(755,432,81,81,ord("J"),"GOLPE"));
 array_push(_a,mx_touch_button(848,418,86,86,vk_space,"SALTO"));
 array_push(_a,mx_touch_button(765,357,72,62,ord("Q"),instance_exists(_p)&&_p.pinata_cd>0?"PINATA "+string(ceil(_p.pinata_cd/60)):"PINATA"));
 array_push(_a,mx_touch_button(848,344,86,62,ord("F"),!instance_exists(_p)||!_p.mariachi_ready?"GUITARRA":(_p.mariachi_cd>0?"MUSIC "+string(ceil(_p.mariachi_cd/60)):"MARIACHI")));
 array_push(_a,mx_touch_button(676,449,67,64,ord("E"),"USAR"));
 return _a;
}
function mx_pause_set(_pause){
 if(global.mx_paused==_pause)return;
 global.mx_paused=_pause;
 if(_pause){audio_pause_all();if(instance_exists(obj_world))with(obj_world)mx_save_session();}
 else {audio_resume_all();if(instance_exists(obj_world))with(obj_world)if(ep_pause && ep_voice!=-1)audio_pause_sound(ep_voice);}
 global.mx_touch_down=array_create(256,false);global.mx_touch_pressed=array_create(256,false);
}
function mx_touch_update(){
 if(keyboard_check_pressed(vk_f10) && !mx_mobile())global.mx_touch_preview=!global.mx_touch_preview;
 if(os_type==os_windows && !global.mx_touch_preview && !global.mx_paused){
  if(keyboard_check_pressed(vk_f10)){global.mx_touch_down=array_create(256,false);global.mx_touch_pressed=array_create(256,false);}
  if(instance_exists(obj_world) && !global.mx_ep_active && (keyboard_check_pressed(vk_backspace) || keyboard_check_pressed(vk_escape))){mx_pause_set(true);wait_release=true;}
  return;
 }
 var _old=global.mx_touch_down;var _now=array_create(256,false);
 var _buttons=mx_touch_buttons();
 var _points=[];
 if((mx_touch_visible() || global.mx_paused) && !wait_release)for(var _d=0;_d<10;_d++){
  if(device_mouse_check_button(_d,mb_left))array_push(_points,[device_mouse_x_to_gui(_d),device_mouse_y_to_gui(_d)]);
 }
 _now=mx_touch_sample(_buttons,_points);
 if(wait_release){var _held=false;for(var _d=0;_d<10;_d++)if(device_mouse_check_button(_d,mb_left))_held=true;if(!_held)wait_release=false;}
 global.mx_touch_down=_now;
 for(var _k=0;_k<256;_k++)global.mx_touch_pressed[_k]=_now[_k]&&!_old[_k];
 if(!instance_exists(obj_world))return;
 if(mx_mobile() && os_is_paused()){mx_pause_set(true);wait_release=true;return;}
 var _back=keyboard_check_pressed(vk_backspace) || keyboard_check_pressed(vk_escape) || global.mx_touch_pressed[vk_escape];
 if(!global.mx_ep_active && _back){mx_pause_set(!global.mx_paused);wait_release=true;}
 if(global.mx_paused){
  if(global.mx_touch_pressed[1] || keyboard_check_pressed(vk_enter)){mx_pause_set(false);wait_release=true;}
  else if(global.mx_touch_pressed[2]){with(obj_world)mx_save_session();mx_pause_set(false);wait_release=true;room_goto(rm_menu);}
 }
}
function mx_touch_draw(){
 if(!instance_exists(obj_world))return;
 if(global.mx_paused){draw_set_alpha(0.85);draw_set_color(c_black);draw_rectangle(0,0,960,540,false);draw_set_alpha(1);draw_set_halign(fa_center);draw_set_color(c_white);draw_text(480,160,"JUEGO EN PAUSA");}
 if(mx_touch_visible() || global.mx_paused){
  var _bs=mx_touch_buttons();draw_set_halign(fa_center);draw_set_valign(fa_middle);
  for(var _i=0;_i<array_length(_bs);_i++){
   var _b=_bs[_i];var _active=global.mx_touch_down[_b[4]];
   draw_set_alpha(_active?0.78:(global.mx_paused?0.85:0.32));draw_set_color(_active?make_color_rgb(150,63,27):make_color_rgb(17,24,39));draw_roundrect(_b[0],_b[1],_b[2],_b[3],false);
   draw_set_alpha(_active?1:0.8);draw_set_color(make_color_rgb(248,206,124));draw_roundrect(_b[0],_b[1],_b[2],_b[3],true);draw_set_alpha(1);var _size=global.mx_paused?1:0.78;draw_text_transformed((_b[0]+_b[2])/2,(_b[1]+_b[3])/2,_b[5],_size,_size,0);
  }
 }
 draw_set_alpha(1);draw_set_halign(fa_left);draw_set_valign(fa_top);draw_set_color(c_white);
}


// Pure hit testing shared by device input and the runtime regression checks.
function mx_touch_sample(_buttons,_points){
 var _keys=array_create(256,false);
 for(var _d=0;_d<array_length(_points);_d++)for(var _b=0;_b<array_length(_buttons);_b++){
  var _r=_buttons[_b];var _pt=_points[_d];
  if(point_in_rectangle(_pt[0],_pt[1],_r[0],_r[1],_r[2],_r[3])){_keys[_r[4]]=true;break;}
 }
 return _keys;
}

