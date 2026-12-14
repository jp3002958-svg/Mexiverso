if(keyboard_check_pressed(vk_f11))window_set_fullscreen(!window_get_fullscreen());
if(keyboard_check_pressed(vk_escape)) {room_goto(rm_menu);exit;}
if(keyboard_check_pressed(ord("V"))) {global.mx_story_mute=!global.mx_story_mute;audio_sound_gain(voice_handle,global.mx_story_mute?0:1,100);}
if(keyboard_check_pressed(ord("A"))) {
 auto_play=!auto_play;
 if(auto_play)audio_resume_sound(voice_handle);else audio_pause_sound(voice_handle);
}
if(keyboard_check_pressed(vk_left)) {story_seek(scene-1);exit;}
if(keyboard_check_pressed(vk_enter)||keyboard_check_pressed(vk_space)||keyboard_check_pressed(vk_right)||mouse_check_button_pressed(mb_left)) {
 if(scene<array_length(story_starts)-1)story_seek(scene+1);else room_goto(rm_menu);exit;
}
if(auto_play) {
 if(audio_is_playing(voice_handle))voice_position=max(0,audio_sound_get_track_position(voice_handle));
 else {voice_position=story_length;voice_tail+=delta_time/1000000;if(voice_tail>=2) {room_goto(rm_menu);exit;}}
}
scene=0;
for(var _i=1;_i<array_length(story_starts);_i++)if(voice_position>=story_starts[_i])scene=_i;
ticks=clamp((voice_position-story_starts[scene])*60,0,story_duration[scene]);

// Interpolate between audio clock updates; bound drift and snap after a seek.
if(auto_play){
 var _dt=min(delta_time/1000000,0.05);
 visual_position+=_dt;
 if(abs(visual_position-voice_position)>0.20)visual_position=voice_position;
 else visual_position=lerp(visual_position,voice_position,1-exp(-8*_dt));
 visual_position=clamp(visual_position,story_starts[scene],min(story_length,voice_position+0.08));
}
