if(mx_room_editable(room)) {
 var _cam=view_camera[0];var _cx=camera_get_view_x(_cam);var _cy=camera_get_view_y(_cam);
 if(x+32<_cx || x>_cx+960 || y+32<_cy || y>_cy+540)exit;
 var _shade=mx_material==4?205:255;_shade-=mx_variant*5;
 var _material=mx_material;if(_material==2 && y>=800)_material=5;
 mx_relief(_material,x,y,32,32,make_color_rgb(_shade,_shade,_shade));
 // Lit bevel inside the cell and dark lower face create depth without fake collision edges.
 draw_set_alpha(0.25);draw_set_color(make_color_rgb(255,227,173));draw_triangle(x,y,x+31,y,x,y+5,false);
 draw_set_color(make_color_rgb(5,13,26));draw_triangle(x+31,y+5,x+31,y+31,x+26,y+31,false);draw_set_alpha(1);
 draw_set_color(make_color_rgb(27,30,35));draw_line(x,y+31,x+31,y+31);draw_line(x+31,y,x+31,y+31);
 if(mx_top) {
  var _edge=mx_material==3?make_color_rgb(115,173,55):(mx_material==1?make_color_rgb(233,172,87):make_color_rgb(212,198,155));
  draw_set_color(_edge);draw_rectangle(x,y,x+30,y+2,false);
  draw_set_color(make_color_rgb(85,73,58));draw_line(x,y+4,x+30,y+4);
  if(mx_material==3){draw_set_color(make_color_rgb(62,105,43));draw_rectangle(x+3,y+3,x+9,y+6,false);}
 } else {draw_set_alpha(0.16);draw_set_color(c_black);draw_rectangle(x,y,x+31,y+31,false);draw_set_alpha(1);}
 draw_set_color(c_white);exit;
}
var _w=32*image_xscale; var _h=32*image_yscale;
var _top=spr_hierba;var _fill=spr_tierra;
if (x>=880 && x<1850) {_top=spr_greca;_fill=spr_piedra;}
if (x>=1850) {_top=spr_greca;_fill=spr_tierra;}
for (var _yy=0;_yy<_h;_yy+=64) {
 for(var _xx=0;_xx<_w;_xx+=64) draw_sprite_part(_yy==0 ? _top : _fill,0,0,0,min(64,_w-_xx),min(64,_h-_yy),x+_xx,y+_yy);
}
// Narrow ledges use a stone lip with a readable top edge.
if (_h<32) {draw_set_color(make_color_rgb(246,201,116));draw_line(x,y,x+_w,y);draw_set_color(c_white);}
