draw_sprite_ext(art,(anim div 20) mod sprite_get_number(art),x,y,0.75,0.75,0,c_white,1);
var _p=instance_find(obj_player,0);
if (instance_exists(_p) && _p.hp>0 && point_distance(x,y,_p.x+14,_p.y+44)<90 && instance_nearest(_p.x+14,_p.y+44,obj_npc)==id) {
 draw_set_halign(fa_center);draw_set_color(make_color_rgb(255,226,149));draw_text(x,y-90,(mx_touch_visible()?"USAR: ":"E  ")+who);draw_set_halign(fa_left);draw_set_color(c_white);
}

