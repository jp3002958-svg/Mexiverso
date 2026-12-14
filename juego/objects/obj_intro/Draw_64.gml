var _w=display_get_gui_width(),_h=display_get_gui_height();
var _u=min(_w/960,_h/540);var _t=load_time;
draw_clear(make_color_rgb(8,12,23));
// Cover the screen without changing the artwork aspect ratio.
var _s=max(_w/sprite_get_width(spr_ciudad_charro),_h/sprite_get_height(spr_ciudad_charro))*(1.03+min(_t,5)*0.004);
var _bw=sprite_get_width(spr_ciudad_charro)*_s;var _bh=sprite_get_height(spr_ciudad_charro)*_s;
draw_sprite_ext(spr_ciudad_charro,0,(_w-_bw)*0.5+sin(_t*0.15)*8*_u,(_h-_bh)*0.5,_s,_s,0,make_color_rgb(175,166,198),1);
// Dark diagonal editorial panel and warm border frame the hero.
draw_set_color(make_color_rgb(10,16,29));draw_set_alpha(0.94);
draw_triangle(_w*0.58,0,_w,0,_w,_h,false);draw_triangle(_w*0.58,0,_w,_h,_w*0.43,_h,false);
draw_set_alpha(1);draw_set_color(make_color_rgb(236,162,72));draw_line_width(_w*0.58,0,_w*0.43,_h,3*_u);
var _cw=sprite_get_width(spr_xkan_nuevo)/6;var _ch=sprite_get_height(spr_xkan_nuevo)/6;var _hs=_h*0.77/_ch;
shader_set(sh_mariachi_key);
draw_sprite_part_ext(spr_xkan_nuevo,0,0,0,_cw,_ch,_w*0.76-_cw*_hs*0.5,_h*0.12,_hs,_hs,c_white,1);shader_reset();
// Floating golden motes move independently of the panorama.
for(var _i=0;_i<26;_i++){
 var _px=((_i*137+sin(_t*0.6+_i)*16) mod 960)*_w/960;
 var _py=(540-((_i*67+_t*(7+_i mod 5)) mod 540))*_h/540;
 draw_set_color(make_color_rgb(255,200,105));draw_set_alpha(0.25+0.25*sin(_i+_t));draw_circle(_px,_py,(1+_i mod 2)*_u,false);
}
draw_set_alpha(0.82);draw_set_color(c_black);draw_rectangle(0,_h*0.73,_w,_h,false);draw_set_alpha(1);
draw_set_halign(fa_left);draw_set_valign(fa_top);draw_set_color(make_color_rgb(255,205,112));
draw_text_transformed(38*_u,_h-133*_u,"MEXIVERSO",3*_u,3*_u,0);
draw_set_color(c_white);draw_text_transformed(40*_u,_h-85*_u,"RAICES DE UNA LEYENDA",1.1*_u,1.1*_u,0);
draw_set_color(make_color_rgb(191,202,218));draw_text(40*_u,_h-43*_u,"Explora pueblos, descubre secretos y enfrenta leyendas.");
var _rx=_w-42*_u;var _ry=_h-42*_u;
for(var _i=0;_i<10;_i++){
 var _a=_i*36-_t*150;draw_set_alpha((_i+1)/10);draw_set_color(make_color_rgb(255,192,90));
 draw_circle(_rx+lengthdir_x(12*_u,_a),_ry+lengthdir_y(12*_u,_a),2*_u,false);
}
draw_set_alpha(1);draw_set_halign(fa_right);draw_set_color(c_white);draw_text(_w-70*_u,_h-49*_u,"PREPARANDO AVENTURA");
draw_set_color(make_color_rgb(160,170,190));draw_text(_w-28*_u,22*_u,"ENTER: IR AL MENU");draw_set_halign(fa_left);
var _fade=max(1-clamp(_t/0.5,0,1),leaving?clamp(leave_time/0.35,0,1):0);
draw_set_color(c_black);draw_set_alpha(_fade);draw_rectangle(0,0,_w,_h,false);draw_set_alpha(1);draw_set_color(c_white);
