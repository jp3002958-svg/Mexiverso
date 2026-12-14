if(variable_global_exists("mx_paused") && global.mx_paused)exit;
var _difficulty=mx_difficulty();var _pace=[0.75,1,1.4][_difficulty];var _wait=[1.5,1,0.65][_difficulty];
if(global.mx_map || global.arena_intro>0) exit;
if(!balance_ready)mx_enemy_balance();
art_clock+=1;
if((nahual_minion || alebrije_minion) && global.mx_boss_down){instance_destroy();exit;}
if(nahual_launch>0){
 nahual_launch--;var _t=1-nahual_launch/36;
 x=lerp(nahual_from_x,nahual_to_x,_t);y=lerp(nahual_from_y,582,_t)-sin(_t*pi)*100;
 facing=sign(nahual_to_x-nahual_from_x);if(facing==0)facing=1;
 if(nahual_launch==0){vel_y=0;ai_shot_cd=90;ai_melee_cd=40;}exit;
}
hit_anim=max(0,hit_anim-1);
// Let even the finishing blow show its gesture before removing the enemy.
if(hp<=0 && hit_anim>12){vel_y=min(vel_y+0.55,13);mx_move(is_boss?0:push,vel_y);push*=0.82;exit;}

if (hp<=0) {
 mx_enemy_sfx(3);
 var _fx=instance_create_layer(x+16,y+20,"Instances",obj_fx);_fx.kind=1;
 if(is_boss) {global.mx_boss_down=true; with(obj_enemy)if(nahual_minion || alebrije_minion)instance_destroy(); with(obj_player) hp=max_hp; with(obj_poder)if(kind==2)instance_destroy();} else global.defeated+=1;
 if(is_boss && art_kind==1 && room==rm_arena_charro)with(obj_world)mx_epilogue_start();
 instance_destroy(); exit;
}
if (global.won) exit;
var _p=instance_find(obj_player,0); if (!instance_exists(_p)) exit;
if(is_boss) {
 if(_p.hp<=0)exit;
 if(art_kind==1){mx_charro_step(_p);exit;}
 if(art_kind==0){mx_llorona_step(_p);exit;}
 if(art_kind==2){mx_nahual_step(_p);exit;}
 if(art_kind==3){mx_alebrije_step(_p);exit;}
 boss_clock+=1;stun=max(0,stun-1);
 var _speed=0;var _limit=(hp<max_hp/2 ? 65 : 105)*_wait;
 if(boss_phase==0 && boss_clock>=_limit) {boss_phase=1;boss_clock=0;boss_dir=sign(_p.x-x);if(boss_dir==0)boss_dir=-1;target_x=clamp(_p.x+14+(_difficulty==2?clamp(_p.x-_p.xprevious,-7,7)*12:0),60,1220);}
 if(boss_phase==1 && boss_clock>=round(50*_wait)) {boss_phase=2;boss_clock=0;if(attack_pattern==0 && art_kind>=2)vel_y=-12;}
 if(boss_phase==2) {
 if(attack_pattern==0) {
 if(art_kind==1)_speed=boss_dir*8;
 if(art_kind>=2)_speed=boss_dir*4;
 if((art_kind==0 || art_kind==3) && boss_clock mod 14==1) {
 var _w=instance_create_layer(x+16,y+18,"Instances",obj_poder);_w.kind=2;_w.vx=boss_dir*5;_w.vy=0;_w.life=160;_w.rainbow=art_kind==3;
 }
 } else {
 if(art_kind==0 && boss_clock==1) {
 for(var _i=-1;_i<=1;++_i){var _w=instance_create_layer(clamp(target_x+_i*110,40,1240),300,"Instances",obj_poder);_w.kind=2;_w.vx=0;_w.vy=6;_w.life=70;}
 } else if(art_kind==1 && boss_clock mod 16==1) {
 var _w=instance_create_layer(x+16,y+5,"Instances",obj_poder);_w.kind=2;_w.vx=boss_dir*5;_w.vy=0;_w.life=150;_w.red_lasso=true;
 } else if(art_kind==2 && boss_clock==1) {
 for(var _i=-1;_i<=1;_i+=2){var _w=instance_create_layer(x+16,602,"Instances",obj_poder);_w.kind=2;_w.vx=_i*6;_w.vy=0;_w.life=180;_w.shockwave=true;}
 } else if(art_kind==3 && boss_clock mod 12==1) {
 var _w=instance_create_layer(x+16,y-5,"Instances",obj_poder);_w.kind=2;_w.vx=boss_dir*6;_w.vy=sin(boss_clock)*2;_w.life=140;_w.rainbow=true;
 }
 }
 if(boss_clock>=50) {
  if(_difficulty==2 && hp<max_hp/2 && !boss_combo){boss_combo=true;boss_phase=1;boss_clock=0;attack_pattern=1-attack_pattern;boss_dir=sign(_p.x-x);if(boss_dir==0)boss_dir=1;target_x=clamp(_p.x+14,60,1220);}
  else{boss_combo=false;boss_phase=0;boss_clock=0;attack_pattern=1-attack_pattern;}
 }
 }
 // End a Charro charge before its artwork reaches the arena edge.
 if(room==rm_arena_charro && art_kind==1 && boss_phase==2 && attack_pattern==0
 && ((_speed<0 && x+_speed<=100) || (_speed>0 && x+_speed>=1150))) {
  _speed=0;boss_phase=0;boss_clock=0;attack_pattern=1;boss_dir=-boss_dir;
 }
 facing=boss_dir;vel_y=min(vel_y+0.55,13);mx_move(_speed*_pace,vel_y);
 x=clamp(x,room==rm_arena_charro?100:60,room==rm_arena_charro?1150:1180);
 if(place_meeting(x,y,obj_player))with(_p)mx_hurt(1,other.x+16);
 exit;
}

ai_recover=max(0,ai_recover-1);ai_release_flash=max(0,ai_release_flash-1);
var _ground=place_meeting(x,y+2,obj_solid);
var _dx=_p.x-x;var _dy=_p.y-y;var _kind=clamp(art_kind,0,2);
ai_jump_cd=max(0,ai_jump_cd-1);ai_shot_cd=max(0,ai_shot_cd-1);
var _visible=_p.hp>0 && abs(_dx)<[400,640,800][_difficulty] && abs(_dy)<260 && !collision_line(x+16,y+12,_p.x+14,_p.y+20,obj_solid,false,true);
if(_visible || (_p.hp>0 && abs(_dx)<230 && abs(_dy)<170))ai_memory=[120,240,420][_difficulty];else ai_memory=max(0,ai_memory-1);
ai_melee_cd=max(0,ai_melee_cd-1);
ai_reaction=ai_memory>0?min(ai_reaction+1,60):0;
ai_dodge_cd=max(0,ai_dodge_cd-1);
var _chase=ai_reaction>=[36,12,0][_difficulty] && ai_memory>0 && _p.hp>0 && abs(_dx)<800 && abs(_dy)<360;
var _target=0;
if(stun>0) {ai_melee=0;stun--;ai_windup=0;ai_recover=0;ai_release_flash=0;ai_vx=lerp(ai_vx,0,0.2);_target=push;push*=0.82;}
else {
 if(_chase && abs(_dx)>12 && ai_windup==0 && ai_recover==0 && ai_melee==0)facing=sign(_dx);if(facing==0)facing=1;
 var _speed=[3.6,4.25,3.25][_kind]*_pace;
 _target=facing*(_chase?_speed:0.95);
 if(_chase && abs(_dx)<40)_target=0;
 var _wall=place_meeting(x+facing*12,y,obj_solid);
 var _edge=_ground && !collision_point(x+16+facing*32,y+46,obj_solid,false,true);
 var _landing=false;
 // Search a reachable landing, including the descending flight and head clearance.
 var _jump_vx=0;
 if(_ground && _chase && ai_melee==0 && ai_jump_cd==0 && (_wall || _edge || _dy<-38)){
  for(var _scan=64;_scan<=[160,240,320][_difficulty];_scan+=16){
   var _tx=x+16+facing*_scan;
   for(var _lift=-112;_lift<=80;_lift+=16){
    if(_dy<-38 && _lift>-24 && !_edge)continue;
    var _ty=y+38+_lift;
    if(!collision_point(_tx,_ty,obj_solid,false,true) || collision_rectangle(_tx-15,_ty-39,_tx+15,_ty-2,obj_solid,false,true))continue;
    var _disc=14*14+2*0.8*_lift;if(_disc<=0)continue;
    var _flight=(14+sqrt(_disc))/0.8;var _vx=_scan/_flight;
    if(_vx>_speed*1.2 || _vx<1.3)continue;
    var _clear=true;
    for(var _t=3;_t<_flight-2;_t+=3){
     var _px=x+facing*_vx*_t;var _py=y-14*_t+0.4*_t*_t;
     if(collision_rectangle(_px+1,_py+1,_px+30,_py+36,obj_solid,false,true)){_clear=false;break;}
    }
    if(_clear){_landing=true;_jump_vx=facing*_vx;break;}
   }
   if(_landing)break;
  }
 }
 if(_ground && ai_windup==0 && ai_recover==0 && ai_melee==0 && ai_jump_cd==0 && _landing){vel_y=-14;ai_jump_cd=round(40*_wait);ai_air_vx=_jump_vx;ai_vx=_jump_vx;_target=_jump_vx;}
 else if(_ground && (_wall || _edge)) {if(!_chase)facing=-facing;_target=0;}
 if(!_ground && ai_air_vx!=0)_target=ai_air_vx;
 if(_ground && vel_y>=0)ai_air_vx=0;
 if(_ground && _chase && abs(_dx)<76 && abs(_dy)<46 && ai_melee_cd==0 && ai_windup==0 && ai_recover==0){
  ai_melee=30;ai_melee_cd=round(65*_wait);ai_attack_facing=facing;
 }
 if(ai_melee>0){
  ai_melee--;_target=0;
  if(ai_melee==18){
   mx_enemy_sfx(0);
   if(abs(_p.x-x)<82 && abs(_p.y-y)<48 && (_p.x-x)*ai_attack_facing>=-8
   && !collision_line(x+16,y+15,_p.x+14,_p.y+20,obj_solid,false,true))with(_p)mx_hurt(1,other.x+16);
  }
 }
 if(_chase && _ground && ai_melee==0 && ai_recover==0 && _visible && ai_shot_cd==0 && ai_windup==0 && abs(_dx)>95 && abs(_dx)<500) {ai_windup=round(28*_wait);ai_attack_facing=facing;ai_aim=point_direction(x+16,y+12,_p.x+14,_p.y+20);}
 if(ai_windup>0) {
  ai_windup--;_target*=0.25;
  if(ai_windup==0) {
   ai_recover=20;ai_release_flash=8;
   if(_difficulty==2)ai_aim=point_direction(x+16,y+12,_p.x+14+clamp(_p.x-_p.xprevious,-7,7)*12,_p.y+20);
   if(_difficulty==0)ai_aim+=irandom_range(-12,12);
   // Each type has a different projectile trajectory, not only a different colour.
   if(!collision_line(x+16,y+12,_p.x+14,_p.y+20,obj_solid,false,true)) {
    mx_enemy_sfx(1);
    var _count=_kind==1?3:1;
    for(var _i=0;_i<_count;_i++) {
     var _shot=instance_create_layer(x+16+ai_attack_facing*[30,34,28][_kind],y+[-4,12,-6][_kind],"Instances",obj_enemy_shot);_shot.power_kind=_kind;
     var _angle=ai_aim+(_count==3?(_i-1)*13:0);
     _shot.vx=lengthdir_x(_kind==0?5.4:4.5,_angle);_shot.vy=lengthdir_y(_kind==0?5.4:4.5,_angle);
     if(_kind==2){_shot.vx=clamp(_dx/52,-4.8,4.8);_shot.vy=clamp((_dy-0.5*0.20*52*52)/52,-8,-2);}
    }
   }
   ai_shot_cd=round(([95,130,115][_kind]+irandom(30))*_wait);
  }
 }
 if(ai_recover>0)_target*=0.15;
 // Hard mode reads a nearby melee wind-up and hops back only onto solid ground.
 if(_difficulty==2 && _ground && _chase && ai_dodge_cd==0 && _p.attack_timer>7 && abs(_dx)<110 && ai_melee==0 && ai_windup==0 && ai_recover==0
 && collision_point(x+16-facing*72,y+46,obj_solid,false,true)
 && !collision_rectangle(x-facing*72,y-65,x+30,y-2,obj_solid,false,true)){
  vel_y=-8;ai_air_vx=-facing*3.2;_target=ai_air_vx;ai_dodge_cd=150;
 }
 ai_vx=lerp(ai_vx,_target,_ground?0.22:0.12);_target=ai_vx;
}
vel_y=min(vel_y+0.8,17);mx_move(_target,vel_y);ai_anim+=abs(x-xprevious)*0.12+0.05;
if(stun<=0 && _p.hp>0 && place_meeting(x,y,obj_player)){
 if(_p.invuln<=0)mx_enemy_sfx(0);
 with(_p)mx_hurt(1,other.x+16);
}
if(y>room_height+80){global.defeated++;instance_destroy();}
