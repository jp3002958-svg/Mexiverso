// Contact shadow follows the nearest real collision floor, not the player's airborne feet.
if(mx_room_editable(room)) {
 var _foot=y+44;var _floor=1000000000;var _cx=x+14;
 for(var _i=0;_i<instance_number(obj_solid);_i++) {
  var _tile=instance_find(obj_solid,_i);
  if(_cx>=_tile.bbox_left && _cx<=_tile.bbox_right && _tile.bbox_top>=_foot-3 && _tile.bbox_top<_floor)_floor=_tile.bbox_top;
 }
 var _height=max(0,_floor-_foot);
 if(_height<180) {
  var _radius=18+_height*0.035;var _opacity=0.34*(1-_height/200);
  draw_set_color(make_color_rgb(9,12,25));draw_set_alpha(_opacity*0.4);
  draw_ellipse(_cx-_radius-4,_floor-3,_cx+_radius+4,_floor+6,false);
  draw_set_alpha(_opacity);draw_ellipse(_cx-_radius,_floor-1,_cx+_radius,_floor+4,false);
  draw_set_alpha(1);draw_set_color(c_white);
 }
}
// Dedicated back-facing ladder poses, anchored to the same collision feet.
if(hp>0 && mx_ladder>=0) {
 var _cf=((floor(climb_clock) mod 6)+6) mod 6;
 var _sw=sprite_get_width(spr_xkan_escalera)/6;
 var _sh=sprite_get_height(spr_xkan_escalera);
 var _cs=78/(_sh*0.80);
 var _ca=(invuln>0 && (invuln div 5) mod 2==0)?0.4:1;
 draw_sprite_part_ext(spr_xkan_escalera,0,_cf*_sw,0,_sw,_sh,x+14-_sw*_cs*0.5,y+44-_sh*_cs*0.91,_cs,_cs,c_white,_ca);
 exit;
}
// Animation changes never alter the separate gameplay collision mask.
var _state=0;
if(hp<=0)_state=5;
else if(invuln>48)_state=4;
else if(attack_timer>0)_state=3;
else if(cast_timer>0)_state=6;
else if(!place_meeting(x,y+2,obj_solid))_state=2;
else if(abs(x-xprevious)>0.1)_state=1;
if(_state!=xkan_state) {xkan_state=_state;xkan_state_start=art_clock;}
var _elapsed=art_clock-xkan_state_start;var _row=_state;var _frame=0;
switch(_state) {
 case 0:_frame=floor(_elapsed/9) mod 6;break;
 case 1:_frame=floor(_elapsed/3.3) mod 6;break;
 case 2:_frame=vel_y<-7?1:(vel_y<-2?2:(vel_y<2?3:4));break;
 case 3:_frame=clamp(floor((12-attack_timer)/2),0,5);break;
 case 4:_frame=min(2,floor(_elapsed/4));break;
 case 5:_frame=min(5,floor(death_clock/7));break;
 case 6:_row=4;_frame=3+min(2,floor((18-cast_timer)/6));break;
}
var _cw=sprite_get_width(spr_xkan_nuevo)/6;var _ch=sprite_get_height(spr_xkan_nuevo)/6;
var _scale=78/_ch;var _alpha=(invuln>0 && (invuln div 5) mod 2==0)?0.4:1;
// Native animated sprites: the editor preview and gameplay share these frames.
if(_state==1 || _state==3) {
 var _native=_state==1?spr_xkan_correr_actual:spr_xkan_ataque_actual;
 var _ns=78/sprite_get_height(_native);
 shader_set(sh_mariachi_key);
 draw_sprite_ext(_native,_frame,x+14,y+44,facing*_ns,_ns,0,c_white,_alpha);
 shader_reset();exit;
}
shader_set(sh_mariachi_key);
draw_sprite_part_ext(spr_xkan_nuevo,0,_frame*_cw,_row*_ch,_cw,_ch,x+14-facing*_cw*_scale*0.5,y+44-_ch*_scale*0.97,facing*_scale,_scale,c_white,_alpha);
shader_reset();
