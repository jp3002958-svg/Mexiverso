if(variable_global_exists("mx_paused") && global.mx_paused)exit;
anim+=1;y=base_y+sin(anim/16)*4;
var _p=instance_find(obj_player,0);
if (instance_exists(_p) && _p.hp>0 && point_distance(x,y,_p.x+14,_p.y+20)<30) {
 global.coins+=1;var _fx=instance_create_layer(x,y,"Instances",obj_fx);_fx.kind=0;instance_destroy();
}
