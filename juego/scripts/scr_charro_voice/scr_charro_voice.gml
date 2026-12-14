/// @description Presentacion y voz contextual del Charro. Contexto: obj_world.
function mx_charro_voice_init() {
 charro_channel=-1;charro_intro=false;charro_line=-1;charro_text="";
 charro_gap=0;charro_cooldown=0;charro_paused=false;charro_used=array_create(10,false);
 charro_sounds=[snd_charro_inicio_01,snd_charro_inicio_02,snd_charro_inicio_03,snd_charro_inicio_04,snd_charro_combate_01,snd_charro_combate_02,snd_charro_combate_03,snd_charro_combate_04,snd_charro_combate_05,snd_charro_combate_06];charro_words=["Así que tú eres quien se atreve a cruzar mi camino.", "En el Barrio Seis de Enero, hasta las campanas callan cuando llego.", "Mírame bien. Soy el Charro Negro. Y esta noche, vengo a cobrar.", "Desenfunda tu valor. Que empiece tu última serenata.", "Ándale, valiente. Quiero escuchar cómo tiembla tu coraje.", "Puedes correr. Mi sombra ya conoce tus pasos.", "¿Eso es todo? Hasta el viento golpea más fuerte.", "Escucha esa guitarra. Cada cuerda anuncia tu derrota.", "Me hiciste sangrar. Ahora vas a conocer la oscuridad.", "Se acabaron los juegos. ¡Aquí mando yo!"];
}
function mx_charro_say(_line) {
 if(charro_channel!=-1 && audio_is_playing(charro_channel))return false;
 charro_line=_line;charro_text=charro_words[_line];
 charro_channel=audio_play_sound(charro_sounds[_line],10,false);
 audio_sound_gain(charro_channel,1,0);charro_used[_line]=true;return true;
}
function mx_charro_voice_start(_resume) {
 if(room!=rm_arena_charro || global.mx_boss_down || _resume)return;
 var _p=instance_find(obj_player,0);var _b=noone;with(obj_enemy)if(is_boss)_b=id;
 if(!instance_exists(_p)||!instance_exists(_b))return;
 _p.x=380;_p.y=576;_p.vel_y=0;_p.facing=1;
 _b.x=850;_b.y=576;_b.vel_y=0;_b.facing=-1;_b.boss_dir=-1;
 charro_intro=true;global.arena_intro=2;mx_charro_say(0);
}
function mx_charro_voice_stop() {
 if(charro_channel!=-1)audio_stop_sound(charro_channel);
 charro_channel=-1;charro_text="";charro_intro=false;
}
function mx_charro_voice_update() {
 if(room!=rm_arena_charro)return;
 var _p=instance_find(obj_player,0);var _b=noone;with(obj_enemy)if(is_boss)_b=id;
 if(!instance_exists(_p)||_p.hp<=0||!instance_exists(_b)||_b.hp<=0){mx_charro_voice_stop();return;}
 if(global.mx_map){if(charro_channel!=-1 && !charro_paused){audio_pause_sound(charro_channel);charro_paused=true;}return;}
 if(charro_paused){if(charro_channel!=-1)audio_resume_sound(charro_channel);charro_paused=false;}
 var _talking=charro_channel!=-1 && audio_is_playing(charro_channel);
 if(!_talking && charro_channel!=-1){charro_channel=-1;charro_text="";charro_gap=24;charro_cooldown=180;}
 charro_cooldown=max(0,charro_cooldown-1);charro_gap=max(0,charro_gap-1);
 if(charro_intro){
  global.arena_intro=2;_p.facing=1;_b.facing=-1;
  camera_set_view_pos(cam,240,100);
  if(mx_key_pressed(vk_enter)){mx_charro_voice_stop();global.arena_intro=0;charro_cooldown=180;return;}
  if(!_talking && charro_gap==0){if(charro_line<3)mx_charro_say(charro_line+1);else{charro_intro=false;global.arena_intro=0;charro_cooldown=120;}}
  return;
 }
 if(_talking || charro_cooldown>0)return;
 // Highest priority: critical health, phase change, ally, hit, charge, first taunt.
 if(_b.hp<=_b.max_hp*0.25 && !charro_used[9])mx_charro_say(9);
 else if(_b.hp<=_b.max_hp*0.5 && !charro_used[8])mx_charro_say(8);
 else if(mariachi_music!=-1 && !charro_used[7])mx_charro_say(7);
 else if(_b.hit_anim>0 && !charro_used[6])mx_charro_say(6);
 else if(_b.boss_phase==1 && _b.attack_pattern==0 && !charro_used[5])mx_charro_say(5);
 else if(!charro_used[4])mx_charro_say(4);
}
function mx_charro_voice_duck() {
 if(room!=rm_arena_charro || charro_channel==-1)return;
 audio_sound_gain(level_music,(global.mx_music_muted || mariachi_music!=-1)?0:0.08,0);
 if(mariachi_music!=-1)audio_sound_gain(mariachi_music,global.mx_music_muted?0:0.14,0);
}
function mx_charro_voice_draw() {
 if(room!=rm_arena_charro || global.mx_map)return;
 if(charro_intro){
  draw_set_color(c_black);draw_rectangle(0,0,960,48,false);draw_rectangle(0,432,960,540,false);
  draw_set_color(c_gray);draw_text(740,514,"Enter: omitir charla");
 }
 if(charro_text!=""){
  draw_set_alpha(0.9);draw_set_color(c_black);draw_roundrect(110,436,850,510,false);draw_set_alpha(1);
  draw_set_halign(fa_center);draw_set_color(make_color_rgb(245,181,73));draw_text(480,442,"EL CHARRO NEGRO");
  draw_set_color(c_white);draw_text_ext(480,464,charro_text,18,700);draw_set_halign(fa_left);
 }
 draw_set_alpha(1);draw_set_color(c_white);
}
