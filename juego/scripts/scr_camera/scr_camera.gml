/// @description Seguimiento horizontal suave; limites de la room. Contexto: obj_world.
function mx_camera_update() {
var _p=instance_find(obj_player,0);
if (instance_exists(_p)) {
 var _target=clamp(_p.x-440,0,room_width-960);
 camera_set_view_pos(cam,round(lerp(camera_get_view_x(cam),_target,0.12)),round(clamp(_p.y-330,0,room_height-540)));
}

}
