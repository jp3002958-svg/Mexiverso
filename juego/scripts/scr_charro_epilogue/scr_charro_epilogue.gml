/// @description Relato posterior a la derrota del Charro. Contexto: obj_world.
function mx_epilogue_init(){
 global.mx_ep_active=false;
 if(!variable_global_exists("mx_charro_legend"))global.mx_charro_legend=false;
 ep_index=0;ep_time=0;ep_voice=-1;ep_pause=false;
 ep_text=["Ya me venciste, Skan. Ahora escucha cómo perdí la primera vez.", "De muchacho me daba vergüenza volver al pueblo con las manos vacías.", "Una noche, en este mismo cruce, un hombre me ofreció oro suficiente para comprar las tierras donde yo trabajaba.", "Me dijo que volvería por su pago el día de mi muerte. Acepté. A esa edad, uno cree que ese día queda lejos.", "Volvió la noche en que estrené este traje.", "Le ofrecí todo lo que me quedaba. El hombre ni siquiera miró la bolsa. «Tu alma», me dijo. «Eso fue lo que me vendiste».", "Cuando volví a abrir los ojos, ya iba montado.", "Quise tomar el camino a mi casa, pero el caballo me trajo de vuelta al cruce.", "Ahí entendí lo que me tocaba hacer. Si quería bajarme, tendría que convencer a otro de subir.", "Con los años aprendí a reconocer esa mirada. Es la que puse yo cuando vi la bolsa.", "Por eso, si alguna noche encuentras oro tirado en un camino vacío… fíjate primero en las huellas.", "Si llegan hasta la moneda y ahí se acaban, sigue de largo.", "", "LEYENDA DESBLOQUEADA\nEl Charro Negro"];ep_shots=[[0, 1, 2], [3], [4, 5], [6, 7], [8, 9], [10, 11, 12], [13], [14], [13, 14], [15], [15, 17], [17], [16, 17], [17]];ep_duration=[6.2, 6.6, 9.4, 11.0, 6, 11.4, 6, 8.200000000000001, 8.6, 8.6, 8.6, 6.6, 8, 5];
 // Cue points follow pauses between the supplied narration paragraphs.
 ep_starts=[0,9.64,14.9,23.82,35.9,39.72,52.94,57.4,63.3,73.56,80.9,88.84,94.46,98.8385625];
 ep_length=98.8385625;ep_tail=0;
 for(var _i=0;_i<13;_i++)ep_duration[_i]=ep_starts[_i+1]-ep_starts[_i];
 ep_duration[13]=5;
 ep_atlases=[spr_charro_origen_1,spr_charro_origen_2];
}
function mx_epilogue_start(){
 if(global.mx_ep_active)return;
 mx_charro_voice_stop();mx_audio_stop();
 with(obj_poder)instance_destroy();with(obj_enemy_shot)instance_destroy();
 global.mx_map=false;global.mx_ep_active=true;global.arena_intro=2;
 ep_index=0;ep_time=0;ep_pause=false;
 with(obj_player){vel_y=0;knock=0;attack_timer=0;cast_timer=0;}
 ep_voice=audio_play_sound(snd_charro_origen,10,false);ep_tail=0;
}
function mx_epilogue_enter(){
 ep_time=0;ep_tail=0;
 if(ep_index<13){
  if(ep_voice==-1 || !audio_is_playing(ep_voice))ep_voice=audio_play_sound(snd_charro_origen,10,false);
  audio_sound_set_track_position(ep_voice,ep_starts[ep_index]);
 } else if(ep_voice!=-1){audio_stop_sound(ep_voice);ep_voice=-1;}
}
function mx_epilogue_finish(){
 if(ep_voice!=-1)audio_stop_sound(ep_voice);ep_voice=-1;
 global.mx_ep_active=false;global.arena_intro=0;global.mx_charro_legend=true;
 with(obj_player){hp=max_hp;invuln=120;}
 mx_audio_start();mx_save_session();
}
function mx_epilogue_update(){
 global.arena_intro=2;
 if(mx_key_pressed(vk_f11))if(!mx_mobile())window_set_fullscreen(!window_get_fullscreen());
 if(mx_key_pressed(ord("A"))){ep_pause=!ep_pause;if(ep_voice!=-1){if(ep_pause)audio_pause_sound(ep_voice);else audio_resume_sound(ep_voice);}}
 if(mx_key_pressed(vk_escape)){mx_epilogue_finish();return;}
 if(ep_pause)return;
 if(ep_index<13){
  if(ep_voice!=-1 && audio_is_playing(ep_voice)){
   var _position=audio_sound_get_track_position(ep_voice);
   ep_index=0;for(var _i=1;_i<13;_i++)if(_position>=ep_starts[_i])ep_index=_i;
   ep_time=max(0,_position-ep_starts[ep_index]);
  } else {ep_index=13;ep_time=0;ep_voice=-1;}
 } else {ep_time+=min(delta_time/1000000,0.1);if(ep_time>=5){mx_epilogue_finish();return;}}
 if(ep_time>0.35 && (mx_key_pressed(vk_enter)||mx_key_pressed(vk_space))){
  if(ep_index>=13)mx_epilogue_finish();else {ep_index++;mx_epilogue_enter();}
 }
}

function mx_epilogue_shot(_shot,_t,_alpha){
 var _spr=ep_atlases[_shot div 9];var _cell=_shot mod 9;
 var _cw=sprite_get_width(_spr)/3;var _ch=sprite_get_height(_spr)/3;
 var _ease=clamp(_t,0,1);_ease=_ease*_ease*(3-2*_ease);
 var _scale=min(920/(_cw-4),340/(_ch-4))*lerp(0.96,1,_ease);
 draw_sprite_part_ext(_spr,0,(_cell mod 3)*_cw+2,(_cell div 3)*_ch+2,_cw-4,_ch-4,480-(_cw-4)*_scale/2,20+(340-(_ch-4)*_scale)/2,_scale,_scale,c_white,_alpha);
}
function mx_epilogue_draw(){
 draw_set_alpha(1);draw_set_color(make_color_rgb(5,7,13));draw_rectangle(0,0,960,540,false);
 var _dur=ep_duration[ep_index];
 var _time=ep_time;
 var _shots=ep_shots[ep_index];var _count=array_length(_shots);
 var _pos=clamp(_time/max(0.1,_dur),0,0.99999)*_count;var _i=floor(_pos);var _t=frac(_pos);
 var _blend=clamp(_t*(_dur/_count)/0.6,0,1);_blend=_blend*_blend*(3-2*_blend);
 var _filter=gpu_get_texfilter();gpu_set_texfilter(true);
 if(_i>0 && _blend<1)mx_epilogue_shot(_shots[_i-1],1,1);
 mx_epilogue_shot(_shots[_i],_t,_i>0?_blend:clamp(ep_time/0.5,0,1));gpu_set_texfilter(_filter);
 draw_set_color(make_color_rgb(226,175,81));draw_line_width(30,374,930,374,2);
 draw_set_halign(fa_center);
 if(ep_index==array_length(ep_text)-1){draw_text(480,393,"LEYENDA DESBLOQUEADA");draw_set_color(c_white);draw_text_transformed(480,426,"El Charro Negro",1.7,1.7,0);}
 else if(ep_text[ep_index]!=""){
  draw_text(480,385,"EL CHARRO NEGRO");draw_set_color(c_white);draw_text_ext(480,412,ep_text[ep_index],22,850);
 }
 draw_set_color(c_gray);draw_text(480,515,"Enter: avanzar   A: "+(ep_pause?"continuar":"pausar")+"   Esc: omitir");
 draw_set_halign(fa_left);draw_set_color(c_white);draw_set_alpha(1);
}
