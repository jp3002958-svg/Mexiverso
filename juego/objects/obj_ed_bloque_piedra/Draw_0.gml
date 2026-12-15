if((mx_mobile() || os_type==os_windows) && mx_room_editable(room)){
 var _left=camera_get_view_x(view_camera[0]),_up=camera_get_view_y(view_camera[0]);
 var _first=max(0,floor(_left/128)-1),_last=min(array_length(global.mx_columns)-1,floor((_left+960)/128));
 // Draw textures together, then all bevels, avoiding a texture change per stone.
 for(var _pass=0;_pass<2;_pass++){
  for(var _j=_first;_j<=_last;_j++){
   var _list=global.mx_columns[_j];
   for(var _k=0;_k<array_length(_list);_k++){
    var _b=_list[_k],_xx=_b[0],_yy=_b[1],_bw=_b[2],_bh=_b[3];
    if(_xx+_bw<_left || _xx>_left+960 || _yy+_bh<_up || _yy>_up+540)continue;
    if(_pass==0){mx_relief(_b[4],_xx,_yy,_bw,_bh,c_white);continue;}
    draw_set_alpha(0.22);draw_set_color(make_color_rgb(6,12,24));
    draw_rectangle(_xx,_yy+_bh-4,_xx+_bw-1,_yy+_bh-1,false);
    draw_rectangle(_xx+_bw-3,_yy+3,_xx+_bw-1,_yy+_bh-1,false);
    if(_b[5]){draw_set_alpha(1);draw_set_color(make_color_rgb(228,203,151));draw_line(_xx,_yy,_xx+_bw-1,_yy);}
   }
  }
 }
 draw_set_color(c_white);draw_set_alpha(1);exit;
}
var _w=sprite_width;var _h=sprite_height;
var _cx=camera_get_view_x(view_camera[0]);var _cy=camera_get_view_y(view_camera[0]);
if(x+_w<_cx || x>_cx+960 || y+_h<_cy || y>_cy+540)exit;
var _top=!collision_point(x+_w/2,y-1,obj_solid,false,true);
var _mat=mx_material;if(_mat==2 && y>=800)_mat=5;
mx_relief(_mat,x,y,_w,_h,c_white);
draw_set_alpha(0.22);draw_set_color(make_color_rgb(6,12,24));draw_rectangle(x,y+_h-4,x+_w-1,y+_h-1,false);draw_rectangle(x+_w-3,y+3,x+_w-1,y+_h-1,false);draw_set_alpha(1);
if(_top){draw_set_color(make_color_rgb(228,203,151));draw_line(x,y,x+_w-1,y);}
draw_set_color(c_white);
