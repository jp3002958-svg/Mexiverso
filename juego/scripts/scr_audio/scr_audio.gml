/// @description Musica de nivel y sustitucion temporal por el mariachi. Contexto: obj_world.
function mx_audio_start() {
 global.mx_enemy_sfx_channels=[];
mariachi_music=-1;
// Level music uses its own channel; narration is never stopped here.
if(!variable_global_exists("mx_music_muted"))global.mx_music_muted=false;
var _track=(room==rm_barranca || room==rm_arena_llorona)?snd_tema_llorona:snd_aventura_san_lucero;
if(room==rm_templo || room==rm_arena_nahual)_track=snd_tema_nahual;
level_music=audio_play_sound(_track,1,true);
audio_sound_gain(level_music,global.mx_music_muted?0:0.28,0);
}
function mx_audio_update() {
// The summoned ally owns the musical cue, including death and room transitions.
var _music_hero=instance_find(obj_player,0);
var _ally_present=false;
if(instance_exists(_music_hero) && _music_hero.hp>0 && !global.won){
 for(var _mi=0;_mi<instance_number(obj_poder);_mi++){
  var _ally=instance_find(obj_poder,_mi);
  if(_ally.kind==1 && _ally.life>0){_ally_present=true;break;}
 }
}
if(_ally_present && mariachi_music==-1){
 mariachi_music=audio_play_sound(snd_mariachi_invocado,2,true);
 audio_sound_gain(mariachi_music,global.mx_music_muted?0:0.65,0);
 audio_sound_gain(level_music,0,180);
}
if(!_ally_present && mariachi_music!=-1){
 audio_stop_sound(mariachi_music);mariachi_music=-1;
 audio_sound_gain(level_music,global.mx_music_muted?0:0.28,300);
}
if(mariachi_music!=-1){
 audio_sound_gain(mariachi_music,global.mx_music_muted?0:0.65,0);
 audio_sound_gain(level_music,0,0);
}
if(mariachi_music==-1)audio_sound_gain(level_music,global.mx_music_muted?0:0.28,0);
if(mx_key_pressed(ord("V"))){global.mx_music_muted=!global.mx_music_muted;audio_sound_gain(level_music,(global.mx_music_muted || mariachi_music!=-1)?0:0.28,200);
 if(mariachi_music!=-1)audio_sound_gain(mariachi_music,global.mx_music_muted?0:0.65,200);}
}
function mx_audio_stop() {
 for(var _i=0;_i<array_length(global.mx_enemy_sfx_channels);_i++)audio_stop_sound(global.mx_enemy_sfx_channels[_i]);
 global.mx_enemy_sfx_channels=[];
 if(variable_instance_exists(id,"level_music"))audio_stop_sound(level_music);
 if(variable_instance_exists(id,"mariachi_music") && mariachi_music!=-1)audio_stop_sound(mariachi_music);
}
