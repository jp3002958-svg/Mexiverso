mx_touch_update();
// Recover missed 60 Hz ticks before the regular Step. Never repeat a button edge.
global.mx_catchup=false;
if(!variable_instance_exists(id,"mx_debt"))mx_debt=0;
if(!instance_exists(obj_world) || global.mx_paused || global.mx_map || global.mx_ep_active || delta_time>150000){
 mx_debt=0;exit;
}
if(obj_world.charro_intro || global.won || !instance_exists(obj_player) || obj_player.hp<=0){mx_debt=0;exit;}
mx_debt=clamp(mx_debt+delta_time*0.000060-1,-0.25,3);
global.mx_catchup=true;
while(mx_debt>=1){
 mx_debt-=1;
 with(obj_player)event_perform(ev_step,ev_step_normal);
 with(obj_enemy)event_perform(ev_step,ev_step_normal);
 with(obj_enemy_shot)event_perform(ev_step,ev_step_normal);
 with(obj_poder)event_perform(ev_step,ev_step_normal);
 with(obj_fx)event_perform(ev_step,ev_step_normal);
 if(global.won || global.mx_ep_active || !instance_exists(obj_player) || obj_player.hp<=0)break;
}
global.mx_catchup=false;
