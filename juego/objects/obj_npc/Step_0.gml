if(variable_global_exists("mx_paused") && global.mx_paused)exit;
if(global.mx_map) exit;
anim+=1; var _p=instance_find(obj_player,0);
if (instance_exists(_p) && _p.hp>0 && !global.won && point_distance(x,y,_p.x+14,_p.y+44)<90 && instance_nearest(_p.x+14,_p.y+44,obj_npc)==id) {
 if (mx_key_pressed(ord("E"))) {global.dialog_name=who;global.dialog=words;global.dialog_timer=300;}
}

