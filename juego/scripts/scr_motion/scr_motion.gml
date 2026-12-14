/// @description Movimiento con colisiones. Requiere vel_y en la instancia.
function mx_move(_dx, _dy) {
 // A ladder jump passes through its platform lip while rising, then lands normally.
 var _ladder_exit=variable_instance_exists(id,"mx_ladder_jump") && mx_ladder_jump && _dy<0;
 var _steps = max(1, ceil(max(abs(_dx), abs(_dy))));
 var _sx = _dx / _steps; var _sy = _dy / _steps;
 repeat (_steps) {
  if (!place_meeting(x + _sx, y, obj_solid)) x += _sx;
  else if(mx_room_editable(room) && _sx!=0 && _dy>=0 && place_meeting(x,y+2,obj_solid)) {
   for(var _rise=1;_rise<=9;_rise++)if(!place_meeting(x+_sx,y-_rise,obj_solid)){x+=_sx;y-=_rise;break;}
  }
  if (!place_meeting(x,y+_sy,obj_solid) || (_ladder_exit && mx_ladder_lip_clear(x,y+_sy))) y += _sy; else vel_y = 0;
 }
}

/// Only the thin floor at the ladder top can be crossed during an upward release.
function mx_ladder_lip_clear(_x,_y){
 var _hits=ds_list_create();collision_rectangle_list(_x,_y,_x+27,_y+43,obj_solid,false,true,_hits,false);
 var _allow=true;
 for(var _i=0;_i<ds_list_size(_hits);_i++){
  var _s=_hits[|_i];
  if(_s.bbox_top<mx_ladder_lip-2 || _s.bbox_bottom>mx_ladder_lip+65)_allow=false;
 }
 ds_list_destroy(_hits);return _allow;
}
