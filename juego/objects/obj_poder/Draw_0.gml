if(kind==2 && alebrije_fx){
 for(var _i=4;_i>=0;_i--){draw_set_alpha(1-_i*0.18);draw_set_color(make_color_hsv((age*5+_i*35) mod 255,220,255));draw_circle(x-vx*_i*1.4,y-vy*_i*1.4,11-_i,false);}
 draw_set_alpha(1);draw_set_color(c_yellow);draw_circle(x,y,5,false);draw_set_color(c_white);draw_circle(x-2,y-2,2,false);exit;
}
if(kind==2 && llorona_fx>0){
 var _cw=sprite_get_width(spr_llorona_mejorada)/4;var _ch=sprite_get_height(spr_llorona_mejorada)/4;
 var _f=(llorona_fx==1?12:14)+(age div 5) mod 2;var _sc=(llorona_fx==1?76:64)/_cw;var _dir=llorona_fx==1?sign(vx):1;if(_dir==0)_dir=1;
 shader_set(sh_llorona_alpha);
 draw_sprite_part_ext(spr_llorona_mejorada,0,(_f mod 4)*_cw,3*_ch,_cw,_ch,x-_dir*_cw*_sc*0.5,y-_ch*_sc*0.5,_dir*_sc,_sc,c_white,1);
 shader_reset();exit;
}
if(kind==1) {
 var _cw=sprite_get_width(spr_mariachi_nuevo)/6;var _ch=sprite_get_height(spr_mariachi_nuevo)/4;
 var _frame=floor(mariachi_clock) mod 6;
 if(mariachi_state==3)_frame=min(5,floor(mariachi_clock));
 var _sc=100/_ch;var _dir=mariachi_facing;
 // New atlas carries a real alpha channel.
 draw_sprite_part_ext(spr_mariachi_nuevo,0,_frame*_cw,mariachi_state*_ch,_cw,_ch,x-_dir*_cw*_sc*0.5,y-_ch*_sc*0.97,_dir*_sc,_sc,c_white,min(1,life/20));

 if(mariachi_pulse>0) {
  var _t=(24-mariachi_pulse)/24;var _travel=28+_t*225;
  draw_set_alpha(min(1,mariachi_pulse/8));draw_set_color(make_color_rgb(255,203,70));
  for(var _line=0;_line<3;_line++)for(var _i=0;_i<14;_i++) {
   var _ax=mariachi_wave_x+mariachi_wave_dir*(_travel-65+_i*5);
   var _bx=_ax+mariachi_wave_dir*5;
   var _ay=mariachi_wave_y+sin(_i*0.5-_t*10)*9+(_line-1)*9;
   var _by=mariachi_wave_y+sin((_i+1)*0.5-_t*10)*9+(_line-1)*9;
   draw_line_width(_ax,_ay,_bx,_by,2);
  }
  for(var _i=0;_i<4;_i++) {
   var _nx=mariachi_wave_x+mariachi_wave_dir*(_travel-50+_i*22);
   var _ny=mariachi_wave_y+sin(_t*8+_i*1.7)*23;
   draw_ellipse(_nx-4,_ny-2,_nx+4,_ny+3,false);draw_line_width(_nx+4,_ny,_nx+4,_ny-15,2);draw_line_width(_nx+4,_ny-15,_nx+10,_ny-10,2);
  }
  draw_set_alpha(1);draw_set_color(c_white);
 }

 exit;
}
if(kind==0 || kind==4) {
 var _frame=kind==4 ? 3 : ((age div 8) mod (kind==1 ? 4 : 3));var _row=kind==1 ? 0 : 1;
 var _sc=kind==1 ? 0.40 : 0.25;var _dir=kind==1 ? 1 : sign(vx);if(_dir==0)_dir=1;
 shader_set(sh_chroma);draw_sprite_part_ext(spr_combate_animado,0,_frame*384,_row*204.8,384,204.8,x-_dir*192*_sc,y-(kind==1 ? 204.8*_sc : 102.4*_sc),_dir*_sc,_sc,c_white,1);shader_reset();
 if(kind==1){draw_set_color(c_yellow);for(var _i=0;_i<3;++_i){var _xx=x-40+_i*40;var _yy=y-85-((age+_i*12) mod 45);draw_circle(_xx,_yy,3,false);draw_line(_xx+3,_yy,_xx+3,_yy-12);}draw_set_color(c_white);}exit;
}
if(kind==0 || kind==3) {
 // Seven-point paper star and collectible guitarron, drawn from original geometry.
 if(kind==0) {
 for(var _i=0;_i<7;++_i) {var _a=_i*360/7+age*5;draw_set_color(make_color_hsv(_i*36,240,255));draw_triangle(x+lengthdir_x(27,_a),y+lengthdir_y(27,_a),x+lengthdir_x(10,_a-24),y+lengthdir_y(10,_a-24),x+lengthdir_x(10,_a+24),y+lengthdir_y(10,_a+24),false);}
 draw_set_color(c_yellow);draw_circle(x,y,11,false);draw_set_color(c_red);draw_line(x,y+12,x-7,y+37);draw_set_color(c_aqua);draw_line(x+5,y+12,x+9,y+32);
 } else {draw_set_color(c_orange);draw_ellipse(x-14,y-8,x+14,y+16,false);draw_rectangle(x-3,y-30,x+3,y,false);draw_set_color(c_black);draw_circle(x,y,5,false);draw_set_color(c_yellow);draw_text(x-68,y-55,"RECOGE: MARIACHI");}
} else if(kind==2) {
 draw_set_color(red_lasso ? c_red : (shockwave ? c_orange : (rainbow ? make_color_hsv(age*12 mod 255,255,255) : c_aqua)));draw_circle(x,y,17,true);draw_circle(x,y,10,true);
} else {
 for(var _i=0;_i<18;++_i){draw_set_color(make_color_hsv(_i*14,220,255));var _a=_i*20;var _r=age*4;draw_rectangle(x+lengthdir_x(_r,_a),y+lengthdir_y(_r,_a),x+lengthdir_x(_r,_a)+5,y+lengthdir_y(_r,_a)+6,false);}
}
draw_set_color(c_white);
