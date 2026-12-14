/// Nahual: readable melee, pounce, and a bounded pack summon.
function mx_nahual_step(_p){
 var _d=mx_difficulty();var _pace=[0.75,1,1.4][_d];var _wait=[1.5,1,0.65][_d];
 boss_clock++;stun=max(0,stun-1);nahual_summon_cd=max(0,nahual_summon_cd-1);
 var _speed=0;var _ground=place_meeting(x,y+2,obj_solid);
 if(boss_phase==0){
  var _dx=_p.x-x;if(abs(_dx)>8)boss_dir=sign(_dx);
  if(abs(_dx)>120)_speed=boss_dir*2.7*_pace;
  if(boss_clock>=round(85*_wait)){
   var _pack=0;with(obj_enemy)if(nahual_minion && hp>0)_pack++;
   attack_pattern=abs(_dx)<155?0:1;
   if(nahual_summon_cd<=0 && _pack<(_d==2?2:1)){
    // Find an unoccupied floor location, away from the player's feet.
    var _spot=-1;
    for(var _i=0;_i<10;_i++){
     var _xx=clamp(x+boss_dir*(180+_i*48),80,room_width-112);
     if(abs(_xx-_p.x)>110 && !collision_rectangle(_xx,582,_xx+31,619,obj_solid,false,true) && collision_point(_xx+16,622,obj_solid,false,true)){_spot=_xx;break;}
    }
    if(_spot>=0){attack_pattern=2;nahual_spawn_x=_spot;}
   }
   target_x=clamp(_p.x,60,room_width-100);boss_phase=1;boss_clock=0;nahual_hit=false;
  }
 }else if(boss_phase==1){
  if(boss_clock>=max(30,round((attack_pattern==2?75:45)*_wait))){
   boss_phase=2;boss_clock=0;
   if(attack_pattern==1 && _ground){vel_y=-12;nahual_leap_vx=clamp((target_x-x)/42,-5*_pace,5*_pace);}
  }
 }else if(boss_phase==2){
  if(attack_pattern==0){
   if(boss_clock>=8 && boss_clock<=17){
    _speed=boss_dir*2*_pace;
    if(!nahual_hit && abs(_p.x-x)<140 && abs(_p.y-y)<65 && (_p.x-x)*boss_dir>=-8 && !collision_line(x+16,y+18,_p.x+14,_p.y+22,obj_solid,false,true)){
     with(_p)mx_hurt(1,other.x+16);nahual_hit=true;
    }
   }
  }else if(attack_pattern==1){_speed=nahual_leap_vx;
  }else if(boss_clock==12){
   var _ally=instance_create_layer(x+16,y-30,"Instances",obj_enemy);
   _ally.art_kind=1;_ally.nahual_minion=true;
   _ally.nahual_launch=36;_ally.nahual_from_x=x+16;_ally.nahual_from_y=y-30;_ally.nahual_to_x=nahual_spawn_x;
   with(_ally)mx_enemy_balance();
   nahual_summon_cd=[780,600,420][_d];
  }
  if(boss_clock>=54 && (attack_pattern!=1 || _ground)){boss_phase=0;boss_clock=0;nahual_leap_vx=0;}
 }
 if(stun>0 && boss_phase==0)_speed*=0.4;
 vel_y=min(vel_y+0.55,13);mx_move(_speed,vel_y);x=clamp(x,60,room_width-100);facing=boss_dir;
 nahual_stride+=abs(x-xprevious)/14;
 if(place_meeting(x,y,obj_player))with(_p)mx_hurt(1,other.x+16);
}
function mx_nahual_frame(){
 if(boss_phase==0)return floor(nahual_stride) mod 4;
 var _base=attack_pattern==0?4:(attack_pattern==1?8:12);
 if(boss_phase==1)return _base+(boss_clock>20?1:0);
 if(attack_pattern==1)return _base+(vel_y<0?1:(place_meeting(x,y+2,obj_solid)?3:2));
 return _base+(boss_clock<8?1:(boss_clock<28?2:3));
}
function mx_nahual_sprite(_frame,_width,_tint){
 var _cw=sprite_get_width(spr_nahual_mejorado)/4;var _ch=sprite_get_height(spr_nahual_mejorado)/4;var _s=_width/_cw;
 shader_set(sh_charro_alpha);
 draw_sprite_part_ext(spr_nahual_mejorado,0,(_frame mod 4)*_cw,(_frame div 4)*_ch,_cw,_ch,x+16-facing*_cw*_s*0.5,y+38-_ch*_s*[0.83,0.83,0.86,0.88][_frame div 4],facing*_s,_s,_tint,1);
 shader_reset();
}
function mx_nahual_draw(){
 mx_nahual_sprite(mx_nahual_frame(),190,hit_anim>18?make_color_rgb(255,145,110):c_white);
 if(attack_pattern==2 && boss_phase==1){
  draw_set_color(c_orange);draw_set_alpha(0.55+sin(art_clock/5)*0.2);draw_ellipse(nahual_spawn_x-16,608,nahual_spawn_x+48,620,true);draw_set_alpha(1);draw_set_color(c_white);
 }
}
function mx_nahual_draw_minion(){
 var _f=floor(ai_anim) mod 4;if(ai_windup>0 || ai_melee>0)_f=5;if(ai_recover>0)_f=7;if(nahual_launch>0)_f=10;
 mx_nahual_sprite(_f,94,hit_anim>18?c_red:make_color_rgb(210,225,255));
}
