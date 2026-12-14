var _col=[make_color_rgb(255,181,58),make_color_rgb(72,240,184),make_color_rgb(188,141,255)][power_kind];
draw_set_color(_col);draw_set_alpha(0.3);draw_line_width(x-vx*3,y-vy*3,x,y,6);draw_set_alpha(1);
if(power_kind==0){draw_circle(x,y,6,false);draw_set_color(c_white);draw_circle(x-1,y-1,2,false);}
else if(power_kind==1){draw_triangle(x-7,y,x,y-5,x+7,y,false);draw_triangle(x-7,y,x,y+5,x+7,y,false);}
else {draw_sprite_ext(spr_ui_calavera_ui,0,x,y,0.22,0.22,sin(age/8)*15,_col,1);}
draw_set_alpha(1);draw_set_color(c_white);
