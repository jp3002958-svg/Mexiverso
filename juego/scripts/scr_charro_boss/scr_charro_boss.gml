/// @description Mounted Charro movement and whip. Context: obj_enemy; points shared by damage and drawing.
function mx_charro_step(_p){
 var _difficulty=mx_difficulty();var _pace=[0.75,1,1.4][_difficulty];var _wait=[1.5,1,0.65][_difficulty];
 boss_clock++;stun=max(0,stun-1);charro_whip_points=[];
 var _speed=0;var _limit=(hp<max_hp/2?65:100)*_wait;
 if(boss_phase==0){
  var _dx=_p.x-x;if(abs(_dx)>8)boss_dir=sign(_dx);
  if(abs(_dx)>260)_speed=boss_dir*1.8*_pace;
  if(_difficulty==2)attack_pattern=abs(_dx)<330?1:0;
  if(boss_clock>=_limit){boss_phase=1;boss_clock=0;charro_whip_hit=false;target_x=_p.x;}
 } else if(boss_phase==1){
  // Direction locks for the warning so the player can dodge behind the rider.
  if(boss_clock>=round(50*_wait)){boss_phase=2;boss_clock=0;charro_whip_hit=false;}
 } else if(boss_phase==2){
  if(attack_pattern==0)_speed=boss_dir*7.5*_pace;
  if(attack_pattern==0 && ((_speed<0 && x+_speed<110)||(_speed>0 && x+_speed>1140))){boss_phase=0;boss_clock=0;attack_pattern=1;_speed=0;}
  else if(boss_clock>=50){
   if(_difficulty==2 && attack_pattern==0 && !boss_combo){boss_combo=true;boss_phase=1;boss_clock=0;attack_pattern=1;charro_whip_hit=false;boss_dir=sign(_p.x-x);if(boss_dir==0)boss_dir=1;}
   else{boss_combo=false;boss_phase=0;boss_clock=0;attack_pattern=1-attack_pattern;}
  }
 }
 charro_vx=lerp(charro_vx,_speed,boss_phase==2?0.24:0.18);
 if(abs(charro_vx)<0.04)charro_vx=0;
 vel_y=min(vel_y+0.55,13);mx_move(charro_vx,vel_y);x=clamp(x,110,1140);facing=boss_dir;
 charro_stride+=abs(x-xprevious)/18;
 // Coil lifts during warning; extension and recovery use the same sampled curve for graphics and hit tests.
 if(attack_pattern==1 && (boss_phase==1 || boss_phase==2)){
  var _reach=0;var _coil=1;
  if(boss_phase==2){
   if(boss_clock<=16)_reach=sin(clamp(boss_clock/16,0,1)*pi/2);
   else _reach=max(0,1-(boss_clock-16)/24);
   _coil=1-_reach;
  }
  var _pose=boss_phase==1?(boss_clock<24?0:1):(boss_clock<8?1:(boss_clock<24?2:3));
  var _ox=x+16+facing*[-29,-47,36,15][_pose];var _oy=y+[-76,-102,-84,-57][_pose];
  for(var _i=0;_i<=20;_i++){
   var _t=_i/20;
   var _px=_ox+facing*(18*_t+340*_reach*_t+sin(_t*pi*2)*18*_coil);
   var _py=_oy+80*_reach*_t-36*sin(_t*pi)+sin(_t*pi*3-boss_clock*0.2)*12*_coil*_t;
   array_push(charro_whip_points,[_px,_py]);
  }
  if(boss_phase==2 && boss_clock>=9 && boss_clock<=23 && !charro_whip_hit){
   for(var _i=1;_i<array_length(charro_whip_points);_i++){
    var _a=charro_whip_points[_i-1];var _b=charro_whip_points[_i];
    if(collision_line(_a[0],_a[1],_b[0],_b[1],obj_solid,false,true))break;
    if(collision_line(_a[0],_a[1],_b[0],_b[1],obj_player,false,true)){
     if(_p.invuln<=0){with(_p)mx_hurt(1,other.x+16);charro_whip_hit=true;}break;
    }
   }
  }
 }
 if(_p.hp>0 && _p.invuln<=0 && collision_rectangle(x-48,y-20,x+78,y+42,obj_player,false,true))with(_p)mx_hurt(1,other.x+16);
}
function mx_charro_draw(){
 var _frame=8;var _moving=abs(charro_vx)>0.15;
 if(_moving)_frame=floor(charro_stride) mod 6;else _frame=6+(art_clock div 24) mod 2;
 if(attack_pattern==1 && boss_phase==1)_frame=boss_clock<24?8:9;
 if(attack_pattern==1 && boss_phase==2)_frame=boss_clock<8?9:(boss_clock<24?10:11);
 var _cw=sprite_get_width(spr_charro_mejorado)/4;var _ch=sprite_get_height(spr_charro_mejorado)/3;
 var _scale=190/_cw;
 var _bob=_moving?sin(charro_stride*pi*2)*1.5:sin(art_clock/18)*0.7;
 draw_set_alpha(0.22);draw_set_color(c_black);draw_ellipse(x-60,y+39,x+88,y+48,false);draw_set_alpha(1);draw_set_color(c_white);
 shader_set(sh_charro_alpha);
 draw_sprite_part_ext(spr_charro_mejorado,0,(_frame mod 4)*_cw,(_frame div 4)*_ch,_cw,_ch,x+16-facing*_cw*_scale*0.5,y+44-_ch*_scale*0.88+_bob,facing*_scale,_scale,hit_anim>18?make_color_rgb(255,180,170):c_white,1);
 shader_reset();
 var _active=boss_phase==2 && boss_clock>=9 && boss_clock<=23;
 for(var _i=1;_i<array_length(charro_whip_points);_i++){
  var _a=charro_whip_points[_i-1];var _b=charro_whip_points[_i];
  draw_set_color(make_color_rgb(65,13,20));draw_line_width(_a[0],_a[1],_b[0],_b[1],5);
  draw_set_color(_active?make_color_rgb(255,191,85):make_color_rgb(187,99,57));draw_line_width(_a[0],_a[1],_b[0],_b[1],2);
 }
 if(_active && array_length(charro_whip_points)>0){var _tip=charro_whip_points[array_length(charro_whip_points)-1];draw_set_color(c_yellow);draw_circle(_tip[0],_tip[1],3,false);}
 draw_set_color(c_white);draw_set_alpha(1);
}
