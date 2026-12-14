game_set_speed(60,gamespeed_fps);view_enabled=false;if(!variable_global_exists("mx_display_started")) {window_set_fullscreen(true);global.mx_display_started=true;}
display_set_gui_size(display_get_width(),display_get_height());
if(surface_exists(application_surface))surface_resize(application_surface,display_get_width(),display_get_height());gpu_set_texfilter(false);
window_set_caption("Mexiverso - El Codice: introduccion");
scene=0;ticks=0;opening=0;auto_play=true;

words=["Mexico: una tierra de historias, criaturas extraordinarias y leyendas.", "El Codice del Mexiverso guardaba las historias y leyendas de Mexico.", "Una noche, el codice se rompio. Sus paginas magicas se dispersaron.", "En los antiguos canales, La Llorona volvio a aparecer entre la niebla.", "Por caminos olvidados, el Charro Negro volvio a cabalgar.", "En lo profundo de los bosques, los nahuales comenzaron a despertar.", "En lugares llenos de color y magia, los alebrijes cobraron vida.", "Las paginas atravesaron pueblos, selvas, montanas, desiertos y ruinas.", "Una pagina llego frente a Xkan. Aquel encuentro cambiaria su destino.", "Entre la luz aparecio Ixtli, el espiritu guardian del codice.", "Comenzo una aventura para recuperar las paginas perdidas del Mexiverso.", "Antiguos secretos y leyendas que habian vuelto a cobrar vida.", "Cada pagina abre un nuevo mundo. Cada mundo guarda nuestra historia.", "Cada leyenda revela un secreto. Las historias viven mientras alguien las cuenta.", "MEXIVERSO 1: RAICES DE UNA LEYENDA"];

if(!variable_global_exists("mx_story_mute"))global.mx_story_mute=false;
story_starts=[0, 18.45, 31.45, 48.05, 53.9, 60.25, 65.5, 71.3, 81.6, 92.8, 100.5, 108.95, 113.95, 122.15, 135.15];
story_length=139.62448979591838;
story_duration=[];
for(var _i=0;_i<array_length(story_starts);_i++)story_duration[_i]=60*((_i<array_length(story_starts)-1?story_starts[_i+1]:story_length)-story_starts[_i]);
voice_handle=audio_play_sound(snd_narracion_historia,10,false);
audio_sound_gain(voice_handle,global.mx_story_mute?0:1,0);
voice_position=0;voice_tail=0;visual_position=0;
function story_seek(_scene) {
 scene=clamp(_scene,0,array_length(story_starts)-1);voice_position=story_starts[scene];voice_tail=0;
 if(!audio_is_playing(voice_handle) && !audio_is_paused(voice_handle)) {
  voice_handle=audio_play_sound(snd_narracion_historia,10,false);
  audio_sound_gain(voice_handle,global.mx_story_mute?0:1,0);
 }
 audio_sound_set_track_position(voice_handle,voice_position);
 if(!auto_play)audio_pause_sound(voice_handle);
 ticks=0;visual_position=voice_position;
}

story_panels=[[[0, 0], [418, 0], [355, 364], [0, 364]], [[418, 0], [765, 0], [708, 364], [355, 364]], [[765, 0], [1060, 0], [1000, 364], [708, 364]], [[1060, 0], [1350, 0], [1370, 364], [1000, 364]], [[1350, 0], [1672, 0], [1672, 364], [1370, 364]], [[0, 367], [355, 367], [316, 652], [0, 652]], [[355, 367], [660, 367], [610, 652], [316, 652]], [[660, 367], [989, 367], [933, 652], [610, 652]], [[989, 367], [1290, 367], [1243, 652], [933, 652]], [[1290, 367], [1672, 367], [1672, 652], [1243, 652]], [[0, 656], [375, 656], [414, 941], [0, 941]], [[375, 656], [807, 656], [756, 941], [414, 941]], [[807, 656], [1155, 656], [1105, 941], [756, 941]], [[1155, 656], [1672, 656], [1672, 941], [1105, 941]]];
story_panel_map=[0,1,2,3,4,5,6,10,7,8,9,11,10,12,13];

view_enabled=true;view_visible[0]=true;view_wport[0]=display_get_width();view_hport[0]=display_get_height();
intro_camera=camera_create_view(0,0,display_get_width(),display_get_height(),0,-1,-1,-1,-1,-1);view_camera[0]=intro_camera;

display_set_gui_maximise(1,1,0,0);


// Real illustrated sequential shots, mapped to the unchanged narration cues.
story_shots=[[0,1,2],[3,4,5],[6,7,8],[9,10],[11,12],[13,14],[15,16],[17],[18,19,20],[21,22],[24,25],[9,11,13,15],[17,25],[23,26],[26]];
story_atlases=[spr_intro_secuencia_1,spr_intro_secuencia_2,spr_intro_secuencia_3];
function story_draw_shot(_shot,_motion,_alpha,_w,_art_h,_pad) {
 var _spr=story_atlases[_shot div 9];var _cell=_shot mod 9;
 var _cw=sprite_get_width(_spr)/3;var _ch=sprite_get_height(_spr)/3;
 // Inset protects against neighbouring frames when filtering at fullscreen.
 var _sw=_cw-4;var _sh=_ch-4;
 var _t=clamp(_motion,0,1);_t=_t*_t*(3-2*_t);
 var _scale=min((_w-2*_pad)/_sw,(_art_h-2*_pad)/_sh)*lerp(0.97,1,_t);
 var _xx=(_w-_sw*_scale)/2;var _yy=(_art_h-_sh*_scale)/2;
 draw_sprite_part_ext(_spr,0,(_cell mod 3)*_cw+2,(_cell div 3)*_ch+2,_sw,_sh,_xx,_yy,_scale,_scale,c_white,_alpha);
}
function story_draw_panel(_scene,_progress,_alpha,_w,_art_h,_pad) {
 var _shots=story_shots[_scene];var _count=array_length(_shots);
 var _pos=clamp(_progress,0,1)*_count;
 var _index=min(_count-1,floor(_pos));var _fraction=clamp(_pos-_index,0,1);
 var _seconds=story_duration[_scene]/60/_count;
 var _blend=clamp(_fraction*_seconds/0.55,0,1);_blend=_blend*_blend*(3-2*_blend);
 if(_index>0 && _blend<1)story_draw_shot(_shots[_index-1],1,_alpha,_w,_art_h,_pad);
 story_draw_shot(_shots[_index],_fraction,_alpha*(_index>0?_blend:1),_w,_art_h,_pad);
}
