var _old=selected;
if(mx_key_pressed(vk_right))selected=(selected+1) mod array_length(clips);
if(mx_key_pressed(vk_left))selected=(selected+array_length(clips)-1) mod array_length(clips);
if(_old!=selected)playhead=0;
if(mx_key_pressed(vk_space))paused=!paused;
if(mx_key_pressed(ord("N"))){paused=true;playhead=floor(playhead)+1;}
if(mx_key_pressed(ord("R")))playhead=0;
if(mx_key_pressed(ord("F")))mirror=-mirror;
if(mx_key_pressed(vk_up))zoom=min(2,zoom+0.25);
if(mx_key_pressed(vk_down))zoom=max(0.5,zoom-0.25);
if(!paused)playhead+=min(delta_time/1000000,0.1)*clips[selected].fps;
if(mx_key_pressed(vk_escape))room_goto(rm_menu);
