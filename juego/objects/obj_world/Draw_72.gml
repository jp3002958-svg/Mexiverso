if(mx_room_editable(room)) {
 gpu_set_texfilter(false);var _cx=camera_get_view_x(cam);var _cy=camera_get_view_y(cam);
 draw_clear(make_color_rgb(13,21,38));
 // One continuous city panorama: preserve aspect ratio and avoid tile seams.
 if(_cy<704){
 var _bgscale=640/sprite_get_height(spr_ciudad_charro);
 var _bgwidth=sprite_get_width(spr_ciudad_charro)*_bgscale;
 var _progress=clamp(_cx/max(1,room_width-960),0,1);
 draw_sprite_ext(spr_ciudad_charro,0,round(_cx-_progress*max(0,_bgwidth-960)),_cy-80,_bgscale,_bgscale,0,[c_white,make_color_rgb(145,180,220),make_color_rgb(125,205,155),make_color_rgb(195,135,235)][global.mx_stage],1);
 draw_set_color(make_color_rgb(19,28,49));draw_set_alpha(0.14);draw_rectangle(_cx,_cy,_cx+960,_cy+540,false);draw_set_alpha(1);
 }
 // Below the plaza floor, rock completely occludes the surface panorama.
 var _rock_top=704;
 if(_cy+540>_rock_top) {
  draw_set_alpha(1);draw_set_color(make_color_rgb(19,25,35));
  draw_rectangle(_cx,max(_rock_top,_cy),_cx+960,_cy+540,false);
  for(var _rx=floor(_cx/64)*64;_rx<_cx+960;_rx+=64) {
   for(var _ry=max(_rock_top,floor(_cy/64)*64);_ry<_cy+540;_ry+=64) {
    var _shade=max(63,102-floor((_ry-_rock_top)/24));
    draw_sprite_ext(spr_piedra,0,_rx,_ry,1,1,0,make_color_rgb(_shade,_shade+3,_shade+9),1);
   }
  }
  draw_set_color(c_white);
 }
 draw_set_color(c_white);exit;
}
if(global.mx_in_arena) {
 var _cx=camera_get_view_x(cam);var _cy=camera_get_view_y(cam);
 draw_clear(make_color_rgb(12,15,30));
 var _tint=[make_color_rgb(230,90,100),make_color_rgb(100,150,235),make_color_rgb(95,160,105),make_color_rgb(200,100,255)][global.mx_stage];
 if(room==rm_arena_charro) {
  // Colonial city behind an open courtyard; scenery has no collision.
  var _scale=640/sprite_get_height(spr_ciudad_charro);
  var _width=sprite_get_width(spr_ciudad_charro)*_scale;
  draw_sprite_ext(spr_ciudad_charro,0,_cx-(_width-960)*0.58,_cy-80,_scale,_scale,0,c_white,0.85);
 } else {
  draw_sprite_ext(spr_panorama,0,_cx,_cy,960/sprite_get_width(spr_panorama),540/sprite_get_height(spr_panorama),0,_tint,0.5);
  for(var _i=0;_i<5;++_i)draw_sprite_ext(spr_columna,0,30+_i*300,428,1,1,0,_tint,1);
 }
 draw_sprite(spr_portal,0,room_width-145,450);
 if(global.mx_boss_down)draw_sprite_ext(spr_ui_magia,0,room_width-80,540,1.4,1.8,0,c_lime,0.7);
 if(global.mx_stage==1){draw_set_alpha(0.15);draw_set_color(c_aqua);for(var _i=0;_i<8;++_i)draw_ellipse(_cx-100+_i*150+sin(art_clock/90)*40,550,_cx+150+_i*150,605,false);draw_set_alpha(1);}
 draw_set_color(c_white);exit;
}
var _cx=camera_get_view_x(cam);var _cy=camera_get_view_y(cam);
draw_clear(make_color_rgb(44,37,69));
var _bw=sprite_get_width(spr_panorama);var _bh=sprite_get_height(spr_panorama);
for(var _tile=0;_tile<3;++_tile)draw_sprite_stretched(spr_panorama,0,_cx*0.20+_tile*2560, _cy-40,2560,620);
// Atmospheric veil keeps the interactive foreground readable.
draw_set_alpha(0.16);draw_set_color(make_color_rgb(41,34,61));draw_rectangle(_cx,_cy,_cx+960,_cy+540,false);draw_set_alpha(1);draw_set_color(c_white);
draw_sprite(spr_casa,0,10,380);draw_sprite(spr_mercado,0,535,430);
draw_sprite(spr_papel_picado,0,120,360);draw_sprite(spr_papel_picado,0,335,345);
draw_sprite(spr_arbol,0,685,390);draw_sprite(spr_arbol,0,960,390);
draw_sprite(spr_columna,0,1250,428);draw_sprite(spr_columna,0,1680,428);
draw_sprite(spr_columna,0,1840,428);
draw_sprite(spr_cactus,0,2090,512);draw_sprite(spr_cactus,0,2360,512);draw_sprite(spr_cactus,0,2850,512);
draw_sprite(spr_maceta,0,440,572);draw_sprite(spr_flores,0,950,560);draw_sprite(spr_flores,0,2560,560);
draw_sprite(spr_caja,0,560,572);draw_sprite(spr_caja,0,690,572);
var _checkx=global.mx_stage==0 ? 1460 : 1730;
draw_sprite(spr_brasero,0,_checkx,468);
var _p=instance_find(obj_player,0);
draw_sprite_ext(spr_ui_marca,0,_checkx+25,448+sin(art_clock/20)*4,0.42,0.42,0,instance_exists(_p)&&_p.checkpoint ? c_lime : c_white,1);
draw_sprite(spr_portal,0,5125,450);
if (global.defeated>=9) {
 gpu_set_blendmode(bm_add);draw_sprite_ext(spr_ui_magia,0,5200,540,1.6,2.1,0,c_white,0.55+sin(art_clock/12)*0.15);gpu_set_blendmode(bm_normal);
}
for(var _b=0;_b<3;++_b) draw_sprite_ext(spr_murcielago,(art_clock div 7+_b) mod 3,1750+_b*110+sin(art_clock/40+_b)*30,345+sin(art_clock/25+_b)*18,0.55,0.55,0,c_white,0.75);


if(global.mx_stage>0) {
 draw_set_alpha(0.12);draw_set_color(global.mx_stage==1 ? c_aqua : c_orange);
 draw_rectangle(_cx,_cy,_cx+960,_cy+540,false);draw_set_alpha(1);draw_set_color(c_white);
}

for(var _i=0;_i<5;++_i) {draw_sprite(spr_columna,0,3020+_i*390,428);draw_sprite(spr_cactus,0,3100+_i*410,512);}
draw_sprite(spr_brasero,0,3990,568);
