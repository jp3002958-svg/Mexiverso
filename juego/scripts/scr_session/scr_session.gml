
function mx_save_path() { return "mexiverso_leyendas_v3.json"; }
function mx_load_session() {
 if (!file_exists(mx_save_path())) return undefined;
 try {
  var _f=file_text_open_read(mx_save_path());var _text=file_text_read_string(_f);file_text_close(_f);
  var _s=json_parse(_text);
  if (!is_struct(_s)) return undefined;
  var _fields=["stage","boss_down","version","x","y","hp","facing","checkpoint","spawn_x","spawn_y","coins","defeated","enemies","pickups"];
  for(var _i=0;_i<array_length(_fields);++_i) if(!variable_struct_exists(_s,_fields[_i])) return undefined;
  if(_s.version!=3 || !is_real(_s.stage) || _s.stage<0 || _s.stage>3 || floor(_s.stage)!=_s.stage || !is_real(_s.x) || !is_real(_s.y) || !is_real(_s.hp) || _s.hp<=0 || _s.hp>5 || !is_real(_s.coins) || !is_real(_s.defeated) || !is_real(_s.spawn_x) || !is_real(_s.spawn_y) || !is_real(_s.facing) || !is_array(_s.enemies) || !is_array(_s.pickups)) return undefined;
  for(var _i=0;_i<array_length(_s.enemies);++_i) {var _e=_s.enemies[_i];if(!is_array(_e)||(array_length(_e)!=5 && array_length(_e)!=6 && array_length(_e)!=7 && array_length(_e)!=8)) return undefined;for(var _j=0;_j<array_length(_e);++_j) if(!is_real(_e[_j])) return undefined;}
  for(var _i=0;_i<array_length(_s.pickups);++_i) {var _e=_s.pickups[_i];if(!is_array(_e)||array_length(_e)!=2) return undefined;if(!is_real(_e[0])||!is_real(_e[1])) return undefined;}
  return _s;
 } catch(_err) { return undefined; }
}
function mx_save_session() {
 var _p=instance_find(obj_player,0);if(!instance_exists(_p)||_p.hp<=0||global.won) return false;
 var _en=[];with(obj_enemy) if(hp>0 && nahual_launch==0) array_push(_en,[x,y,hp,art_kind,is_boss ? 1 : 0,max_hp,nahual_minion?1:0,alebrije_minion?1:0]);
 var _coins=[];with(obj_pickup) array_push(_coins,[x,base_y]);
 var _s={charro_legend:global.mx_charro_legend,layout:10,version:3,arena:global.mx_in_arena,mariachi:_p.mariachi_ready,stage:global.mx_stage,boss_down:global.mx_boss_down,x:_p.x,y:_p.y,hp:_p.hp,facing:_p.facing,checkpoint:_p.checkpoint,spawn_x:_p.spawn_x,spawn_y:_p.spawn_y,coins:global.coins,defeated:global.defeated,enemies:_en,pickups:_coins};
 var _f=file_text_open_write(mx_save_path());if(_f<0) return false;file_text_write_string(_f,json_stringify(_s));file_text_close(_f);return true;
}
function mx_restore_session() {
 var _s=mx_load_session();if(is_undefined(_s)) return false;
 var _p=instance_find(obj_player,0);if(!instance_exists(_p)) return false;
 if(_s.stage!=global.mx_stage || (variable_struct_exists(_s,"arena") && _s.arena!=global.mx_in_arena))return false;
 var _safe_x=_p.x;var _safe_y=_p.y;
 if((room==rm_templo || room==rm_alebrijes) && (!variable_struct_exists(_s,"layout") || _s.layout!=10)){global.coins=_s.coins;return true;}
 if(room==rm_barranca && (!variable_struct_exists(_s,"layout") || _s.layout!=10)){global.coins=_s.coins;return true;}
 if(room==Room1 && (!variable_struct_exists(_s,"layout") || _s.layout!=10)) {global.coins=_s.coins;_p.mariachi_ready=variable_struct_exists(_s,"mariachi") && _s.mariachi;return true;}
 _p.x=clamp(_s.x,0,room_width-28);_p.y=clamp(_s.y,0,room_height-44);_p.hp=_s.hp;_p.facing=_s.facing;_p.checkpoint=_s.checkpoint;_p.spawn_x=_s.spawn_x;_p.spawn_y=_s.spawn_y;_p.invuln=90;_p.mariachi_ready=variable_struct_exists(_s,"mariachi") && _s.mariachi;
 with(_p){
  if(place_meeting(x,y,obj_solid)){x=_safe_x;y=_safe_y;spawn_x=x;spawn_y=y;checkpoint=false;}
  if(place_meeting(spawn_x,spawn_y,obj_solid)){spawn_x=_safe_x;spawn_y=_safe_y;}
 }
 global.mx_boss_down=_s.boss_down;
 global.mx_charro_legend=variable_struct_exists(_s,"charro_legend") && _s.charro_legend;
 global.coins=clamp(_s.coins,0,9999);global.defeated=max(0,_s.defeated);
 with(obj_enemy) instance_destroy();
 for(var _i=0;_i<array_length(_s.enemies);++_i) {var _v=_s.enemies[_i];if(!global.mx_in_arena && _v[4]==1)continue;var _e=instance_create_layer(_v[0],_v[1],"Instances",obj_enemy);_e.hp=_v[2];_e.art_kind=_v[3];_e.nahual_minion=array_length(_v)>6 && _v[6]==1;_e.alebrije_minion=array_length(_v)>7 && _v[7]==1;_e.is_boss=_v[4]==1;if(_e.is_boss)_e.art_kind=mx_stage_boss(global.mx_stage);var _oldmax=array_length(_v)>5?max(1,_v[5]):(_e.is_boss?16+global.mx_stage*4:4);with(_e)mx_enemy_balance();_e.hp=clamp(ceil(_v[2]/_oldmax*_e.max_hp),1,_e.max_hp);}
 with(obj_pickup) instance_destroy();
 for(var _i=0;_i<array_length(_s.pickups);++_i) {var _v=_s.pickups[_i];instance_create_layer(_v[0],_v[1],"Instances",obj_pickup);}
 return true;
}
function mx_settings_save() {
 ini_open("mexiverso_config.ini");ini_write_real("pantalla","completa",window_get_fullscreen());ini_write_real("pantalla","ayuda",global.mx_help);ini_close();
}

function mx_saved_room() {var _s=mx_load_session();if(is_undefined(_s)) return Room1;if(variable_struct_exists(_s,"arena") && _s.arena) return mx_stage_arena(_s.stage);return mx_stage_room(_s.stage);}
