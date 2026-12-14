/// Spectral glide, telegraphed waves and rain. Context: obj_enemy.
function mx_llorona_step(_p){
 var _d=mx_difficulty();var _pace=[0.75,1,1.4][_d];var _wait=[1.5,1,0.65][_d];
 boss_clock++;stun=max(0,stun-1);
 var _goal=0;
 if(boss_phase==0){
  if(abs(_p.x-x)>12)boss_dir=sign(_p.x-x);
  var _distance=abs(_p.x-x);
  if(_distance>310)_goal=boss_dir*2.2*_pace;
  else if(_distance<160)_goal=-boss_dir*1.6*_pace;
  if(boss_clock>=round((hp<max_hp/2?65:100)*_wait)){
   llorona_high=(_p.y+44<600) && _p.vel_y>=0 && collision_rectangle(_p.x,_p.y+44,_p.x+27,_p.y+46,obj_solid,false,true);
   llorona_rain_radius=llorona_high?[1,2,3][_d]:1;
   if(llorona_high)attack_pattern=1;
   boss_phase=1;boss_clock=0;target_x=clamp(_p.x+14+(_d==2?clamp(_p.x-_p.xprevious,-7,7)*10:0),100,room_width-100);
  }
 }else if(boss_phase==1){
  if(boss_clock>=round(55*_wait)){boss_phase=2;boss_clock=0;}
 }else if(boss_phase==2){
  if(attack_pattern==0 && (boss_clock==10 || (boss_clock==28 && _d>0))){
   var _shot=instance_create_layer(x+16+boss_dir*38,y+12,"Instances",obj_poder);
   _shot.kind=2;_shot.llorona_fx=1;_shot.vx=boss_dir*5*_pace;_shot.vy=0;_shot.life=150;
  }
  if(attack_pattern==1 && (boss_clock==10 || (llorona_high && _d>0 && boss_clock==30))){
   for(var _i=-llorona_rain_radius;_i<=llorona_rain_radius;_i++){
    var _shot=instance_create_layer(clamp(target_x+_i*96,40,room_width-40),220,"Instances",obj_poder);
    _shot.kind=2;_shot.llorona_fx=2;_shot.vx=0;_shot.vy=5.5*_pace;_shot.life=80;
   }
  }
  if(boss_clock>=48){
   if(_d==2 && hp<max_hp/2 && !boss_combo){boss_combo=true;boss_phase=1;boss_clock=0;attack_pattern=1-attack_pattern;target_x=clamp(_p.x+14,100,room_width-100);boss_dir=sign(_p.x-x);if(boss_dir==0)boss_dir=1;}
   else{boss_combo=false;boss_phase=0;boss_clock=0;attack_pattern=1-attack_pattern;}
  }
 }
 llorona_vx=lerp(llorona_vx,_goal,0.07);vel_y=min(vel_y+0.55,13);mx_move(llorona_vx,vel_y);x=clamp(x,352,room_width-384);facing=boss_dir;
 if(place_meeting(x,y,obj_player))with(_p)mx_hurt(1,other.x+16);
}
function mx_llorona_draw(){
 var _f=floor(art_clock/11) mod 4;
 if(boss_phase==1)_f=(attack_pattern==0?4:8)+(boss_clock<18?0:1);
 if(boss_phase==2)_f=(attack_pattern==0?4:8)+(boss_clock<10?1:(boss_clock<30?2:3));
 var _cw=sprite_get_width(spr_llorona_mejorada)/4;var _ch=sprite_get_height(spr_llorona_mejorada)/4;var _sc=156/_ch;
 var _bob=sin(art_clock/19)*3;var _xx=x+16-facing*_cw*_sc*0.5;var _yy=y+38-_ch*_sc*0.88+_bob;
 draw_set_alpha(0.2);draw_set_color(c_aqua);draw_ellipse(x-20,y+34,x+52,y+44,false);draw_set_alpha(1);
 shader_set(sh_llorona_alpha);
 // Faint trailing silhouette follows the glide without moving the damage mask.
 if(abs(llorona_vx)>0.2)draw_sprite_part_ext(spr_llorona_mejorada,0,(_f mod 4)*_cw,(_f div 4)*_ch,_cw,_ch,_xx-llorona_vx*5,_yy,facing*_sc,_sc,c_aqua,0.16);
 draw_sprite_part_ext(spr_llorona_mejorada,0,(_f mod 4)*_cw,(_f div 4)*_ch,_cw,_ch,_xx,_yy,facing*_sc,_sc,hit_anim>18?make_color_rgb(255,160,185):c_white,1);
 shader_reset();draw_set_color(c_white);
}
