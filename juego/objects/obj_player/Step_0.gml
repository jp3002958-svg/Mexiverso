if(variable_global_exists("mx_paused") && global.mx_paused)exit;
if(global.mx_ep_active)exit;
if(global.mx_map) exit;
art_clock+=1;cast_timer=max(0,cast_timer-1); if (hp<=0) death_clock+=1;
if (mx_key_pressed(ord("R"))) { room_restart(); exit; }
if (hp<=0 || global.won || global.arena_intro>0) exit;
pinata_cd=max(0,pinata_cd-1);mariachi_cd=max(0,mariachi_cd-1);
if(mx_key_pressed(ord("Q")) && pinata_cd==0) {var _v=instance_create_layer(x+14,y+8,"Instances",obj_poder);_v.vx=facing*7;pinata_cd=100;cast_timer=18;}
if(mx_key_pressed(ord("F")) && mariachi_ready && mariachi_cd==0) {var _v=instance_create_layer(x-45*facing,y+44,"Instances",obj_poder);_v.kind=1;_v.life=300;mariachi_cd=600;cast_timer=18;}
invuln=max(0,invuln-1); attack_timer=max(0,attack_timer-1); attack_cooldown=max(0,attack_cooldown-1);
// Hold position on the illustrated ladder; Space releases for a jump.
var _on_ladder=false;
mx_ladder_lock=max(0,mx_ladder_lock-1);
if(vel_y>=0)mx_ladder_jump=false;
if(mx_room_editable(room)) {
 var _axis=(mx_key_down(ord("S"))||mx_key_down(vk_down))-(mx_key_down(ord("W"))||mx_key_down(vk_up));
 if(mx_ladder<0 && mx_ladder_lock==0 && _axis!=0 && !mx_key_down(vk_space))for(var _i=0;_i<array_length(global.mx_ladders);_i++) {
  var _a=global.mx_ladders[_i];
  if(abs(x+14-_a[0])<22 && y+44>=_a[1]-9 && y+44<=_a[2]+9){mx_ladder=_i;break;}
 }
 if(mx_ladder>=0) {
  var _a=global.mx_ladders[mx_ladder];var _top=_a[1]-44;var _bottom=_a[2]-44;
  x=_a[0]-14;y=clamp(y+_axis*4,_top,_bottom);vel_y=0;_on_ladder=true;
  if(mx_key_pressed(vk_space)){mx_ladder_lip=_a[1];mx_ladder=-1;mx_ladder_lock=24;mx_ladder_jump=true;vel_y=-14;_on_ladder=false; jump_buffer=0;coyote=0;}
  else if((_axis<0 && y<=_top)||(_axis>0 && y>=_bottom)) {
   // Release beyond the lip, avoiding immediate reattachment while Up is held.
   if(_axis<0) {y=_top-2;for(var _lift=0;_lift<24 && place_meeting(x,y,obj_solid);_lift++)y-=1;}
   mx_ladder=-1;mx_ladder_lock=18;_on_ladder=false;
  }
 }
}
var _ground=place_meeting(x,y+2,obj_solid);
coyote=_ground ? 7 : max(0,coyote-1);
if (mx_key_pressed(vk_space)||mx_key_pressed(ord("W"))||mx_key_pressed(vk_up)) jump_buffer=7;
else jump_buffer=max(0,jump_buffer-1);
if (!_on_ladder && jump_buffer>0 && coyote>0) { vel_y=-14; coyote=0; jump_buffer=0; }
if (!(mx_key_down(vk_space)||mx_key_down(ord("W"))||mx_key_down(vk_up)) && vel_y < -5) vel_y=-5;
var _input=(mx_key_down(ord("D"))||mx_key_down(vk_right))-(mx_key_down(ord("A"))||mx_key_down(vk_left));
if (_input!=0) facing=_input;
if(!_on_ladder) {vel_y=min(vel_y+0.8,17);
mx_move(_input*6.3+knock,vel_y);} knock=lerp(knock,0,0.18);
x=clamp(x,0,room_width-28);
if (mx_key_pressed(ord("J"))||mx_key_pressed(ord("X"))) {
 if (attack_cooldown<=0) {
  attack_timer=12; attack_cooldown=23;
  var _left=(facing==1) ? x+12 : x-54;
  var _hits=ds_list_create();
  collision_rectangle_list(_left,y-5,_left+70,y+47,obj_enemy,false,true,_hits,false);
  for(var _i=0; _i<ds_list_size(_hits); ++_i) {
   var _e=_hits[| _i]; with(_e)mx_enemy_hit(1,other.facing,5,18);
  }
  ds_list_destroy(_hits);
 }
}
if (y>room_height+60) { hp=max(0,hp-1); x=spawn_x; y=spawn_y; vel_y=0; knock=0; invuln=90; }
if (!mx_room_editable(room) && !checkpoint && x>(global.mx_stage==0 ? 1400 : 1710) && x<(global.mx_stage==0 ? 1510 : 1810) && y>440) { checkpoint=true; spawn_x=global.mx_stage==0 ? 1440 : 1730; spawn_y=global.mx_stage==0 ? 480 : 470; hp=max_hp; mx_save_session(); }
if(!mx_room_editable(room) && !global.mx_in_arena && x>5100 && global.defeated>=9 && mx_key_pressed(ord("E"))) {
 global.mx_carry_mariachi=mariachi_ready;global.mx_carry_coins=global.coins;global.mx_resume=false;
 room_goto(mx_stage_arena(global.mx_stage));exit;
}
if(global.mx_in_arena && x>room_width-160 && global.mx_boss_down && mx_key_pressed(ord("E"))) {
 if(global.mx_stage==3)global.won=true;
 else {global.mx_carry_coins=global.coins;global.mx_carry_mariachi=mariachi_ready;global.mx_resume=false;room_goto(mx_stage_room(global.mx_stage+1));exit;}
}

if(!mx_room_editable(room) && hp>0 && x>3950 && x<4050 && spawn_x<3900) {checkpoint=true;spawn_x=3990;spawn_y=560;hp=max_hp;mx_save_session();}

if(mx_room_editable(room) && hp>0) {
 for(var _i=0;_i<array_length(global.mx_checks);_i++){var _a=global.mx_checks[_i];if(point_distance(x+14,y+44,_a[0],_a[1])<70 && map_check!=_i){map_check=_i;checkpoint=true;spawn_x=_a[0]-14;spawn_y=_a[1]-44;hp=max_hp;mx_save_session();}}
 var _gate=instance_nearest(x,y,obj_ed_puerta_jefe);
 if(instance_exists(_gate) && x+14>_gate.bbox_left-48 && x<_gate.bbox_right+48 && abs(y+44-_gate.bbox_bottom)<120 && global.defeated>=global.mx_required_enemies && mx_key_pressed(ord("E"))) {global.mx_carry_mariachi=mariachi_ready;global.mx_carry_coins=global.coins;global.mx_resume=false;room_goto(mx_stage_arena(global.mx_stage));}
}

// Advance only with actual ladder travel, reverse when descending.
if(mx_ladder>=0 && hp>0)climb_clock+=(yprevious-y)/12;
