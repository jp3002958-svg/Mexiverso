/// Winged boss: fan volley, dive with punish window, bounded summons.
function mx_alebrije_step(_p){
 var _d=mx_difficulty(),_pace=[0.75,1,1.4][_d],_wait=[1.5,1,0.65][_d];
 boss_clock++;alebrije_summon_cd=max(0,alebrije_summon_cd-1);stun=max(0,stun-1);
 var _tx=x,_ty=y;
 if(boss_phase==0){
  if(abs(_p.x-x)>10)boss_dir=sign(_p.x-x);
  _tx=clamp(_p.x-boss_dir*270,90,room_width-130);_ty=380+sin(art_clock/25)*12;
  if(boss_clock>round(90*_wait)){
   attack_pattern=alebrije_cycle mod 2;alebrije_cycle++;
   var _count=0;with(obj_enemy)if(alebrije_minion && hp>0)_count++;
   if(alebrije_summon_cd==0 && _count<(_d==2?2:1))attack_pattern=2;
   target_x=clamp(_p.x,90,room_width-130);alebrije_target_y=clamp(_p.y,350,582);
   // Fixed landing markers; allies enter from above a clear floor patch.
   alebrije_spawn_x=clamp(x+boss_dir*180,90,room_width-130);
   if(collision_rectangle(alebrije_spawn_x,582,alebrije_spawn_x+31,619,obj_solid,false,true))alebrije_spawn_x=100;
   boss_phase=1;boss_clock=0;
  }
 }else if(boss_phase==1){
  if(boss_clock>=max(35,round((attack_pattern==2?75:50)*_wait))){boss_phase=2;boss_clock=0;}
 }else{
  if(attack_pattern==0 && (boss_clock==12 || (_d==2 && boss_clock==32))){
   var _aim=point_direction(x+16,y+10,target_x+14,alebrije_target_y+20);var _fan=_d==0?1:2;
   for(var _i=-_fan;_i<=_fan;_i++){
    var _shot=instance_create_layer(x+16,y+10,"Instances",obj_poder);_shot.kind=2;_shot.alebrije_fx=true;_shot.vx=lengthdir_x(4.5*_pace,_aim+_i*16);_shot.vy=lengthdir_y(4.5*_pace,_aim+_i*16);_shot.life=160;
   }
  }
  if(attack_pattern==1){
   if(boss_clock<30){_tx=target_x;_ty=alebrije_target_y;}
   // Remain low after swooping so the player can counterattack.
   if(boss_clock>=30){_tx=x;_ty=y;}
  }
  if(attack_pattern==2 && boss_clock==16){
   var _ally=instance_create_layer(x,y,"Instances",obj_enemy);_ally.art_kind=1;_ally.alebrije_minion=true;
   _ally.nahual_launch=36;_ally.nahual_from_x=x;_ally.nahual_from_y=y;_ally.nahual_to_x=alebrije_spawn_x;
   with(_ally)mx_enemy_balance();alebrije_summon_cd=[840,660,480][_d];
  }
  if(boss_clock>=(attack_pattern==1?90:65)){boss_phase=0;boss_clock=0;}
 }
 var _speed=(boss_phase==2 && attack_pattern==1 && boss_clock<30)?8*_pace:2.5*_pace;
 var _vx=clamp((_tx-x)*0.12,-_speed,_speed);var _vy=clamp((_ty-y)*0.12,-_speed,_speed);
 // Recover around a platform rather than pushing indefinitely against its side.
 if(boss_phase==0 && place_meeting(x+_vx,y,obj_solid))_vy=-2.8;
 vel_y=_vy;mx_move(_vx,_vy);x=clamp(x,60,room_width-100);y=clamp(y,220,582);facing=boss_dir;
 if(place_meeting(x,y,obj_player))with(_p)mx_hurt(1,other.x+16);
}
function mx_alebrije_sprite(_f,_width){
 var _cw=sprite_get_width(spr_alebrije_ancestral_nuevo)/4,_ch=sprite_get_height(spr_alebrije_ancestral_nuevo)/4;var _s=_width/_cw;
 shader_set(sh_llorona_alpha);
 draw_sprite_part_ext(spr_alebrije_ancestral_nuevo,0,(_f mod 4)*_cw,(_f div 4)*_ch,_cw,_ch,x+16-facing*_cw*_s*0.5,y+38-_ch*_s*0.85,facing*_s,_s,hit_anim>18?make_color_rgb(255,170,170):c_white,1);
 shader_reset();
}
function mx_alebrije_draw(){
 var _f=floor(art_clock/7) mod 4;
 if(boss_phase>0){var _base=4+attack_pattern*4;_f=_base+(boss_phase==1?(boss_clock<18?0:1):(boss_clock<12?1:(boss_clock<35?2:3)));}
 mx_alebrije_sprite(_f,190);
 if(boss_phase==1){draw_set_color(c_yellow);draw_set_alpha(0.6);var _xx=attack_pattern==2?alebrije_spawn_x:target_x;draw_ellipse(_xx-18,610,_xx+50,620,true);draw_set_alpha(1);draw_set_color(c_white);}
}
function mx_alebrije_draw_minion(){
 var _f=floor(art_clock/8) mod 4;if(ai_windup>0 || ai_melee>0)_f=5;if(ai_recover>0)_f=7;
 mx_alebrije_sprite(_f,90);
}
