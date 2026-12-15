/// @description Seguimiento horizontal suave; limites de la room. Contexto: obj_world.
function mx_camera_update() {
var _p=instance_find(obj_player,0);
if (instance_exists(_p)) {
 var _target=clamp(_p.x-440,0,room_width-960);
 var _blend=(mx_mobile() || os_type==os_windows)?1-power(0.88,clamp(delta_time*0.00006,0.5,3)):0.12;
 camera_set_view_pos(cam,round(lerp(camera_get_view_x(cam),_target,_blend)),round(clamp(_p.y-330,0,room_height-540)));
}

}
