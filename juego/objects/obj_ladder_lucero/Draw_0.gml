var _cam=view_camera[0];var _cy=camera_get_view_y(_cam);var _cx=camera_get_view_x(_cam);
if(x<_cx-40 || x>_cx+1000 || y+ladder_height<_cy || y>_cy+540)exit;
// Cast shadow behind the entire independent ladder.
draw_set_color(make_color_rgb(15,14,23));draw_set_alpha(0.55);
draw_rectangle(x-13,y+5,x-5,y+ladder_height,false);draw_rectangle(x+14,y+5,x+22,y+ladder_height,false);draw_set_alpha(1);
// Rails and rungs are textured pieces, independent from the level background.
for(var _i=0;_i<2;_i++) {
 var _rail=x-19+_i*32;
 for(var _yy=0;_yy<ladder_height;_yy+=32)mx_relief(6,_rail,y+_yy,8,min(32,ladder_height-_yy),c_white);
 draw_set_color(make_color_rgb(234,178,94));draw_line(_rail,y,_rail,y+ladder_height);
}
for(var _r=12;_r<ladder_height;_r+=21) {
 draw_set_color(make_color_rgb(29,20,22));draw_rectangle(x-15,y+_r+4,x+18,y+_r+9,false);
 mx_relief(7,x-15,y+_r,32,6,c_white);
 draw_set_color(make_color_rgb(255,211,122));draw_line(x-15,y+_r,x+16,y+_r);
 draw_set_color(make_color_rgb(216,178,102));draw_rectangle(x-18,y+_r,x-14,y+_r+3,false);draw_rectangle(x+14,y+_r,x+18,y+_r+3,false);
}
draw_set_alpha(1);draw_set_color(c_white);
