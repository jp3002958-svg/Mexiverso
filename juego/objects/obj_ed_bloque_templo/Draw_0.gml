var _w=sprite_width;var _h=sprite_height;
var _cx=camera_get_view_x(view_camera[0]);var _cy=camera_get_view_y(view_camera[0]);
if(x+_w<_cx || x>_cx+960 || y+_h<_cy || y>_cy+540)exit;
var _top=!collision_point(x+_w/2,y-1,obj_solid,false,true);
var _mat=mx_material;if(_mat==2 && y>=800)_mat=5;
mx_relief(_mat,x,y,_w,_h,c_white);
draw_set_alpha(0.22);draw_set_color(make_color_rgb(6,12,24));draw_rectangle(x,y+_h-4,x+_w-1,y+_h-1,false);draw_rectangle(x+_w-3,y+3,x+_w-1,y+_h-1,false);draw_set_alpha(1);
if(_top){draw_set_color(make_color_rgb(228,203,151));draw_line(x,y,x+_w-1,y);}
draw_set_color(c_white);
