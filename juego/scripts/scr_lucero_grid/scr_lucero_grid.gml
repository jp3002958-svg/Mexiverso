function mx_build_lucero_grid() {
 global.mx_zone_names=["PLAZA DEL PUEBLO","MERCADO","BOSQUE DE AHUEHUETES","RUINAS ANTIGUAS","SENDERO DEL JAGUAR","MIRADOR DEL RIO","TEMPLO DEL GUARDIAN"];
 if(room==rm_barranca)global.mx_zone_names=["EMBARCADERO","MERCADO DE LOS CANALES","PASARELAS DE LA NIEBLA","SANTUARIO DEL AGUA","PASEO DEL ECO","RIBERA DEL RIO","CRIPTA DE LA LLORONA"];
 if(room==rm_templo)global.mx_zone_names=["LINDERO DEL BOSQUE","COPAS ANCESTRALES","SENDERO DEL JAGUAR","SANTUARIO DEL NAHUAL","RAICES ANCESTRALES","SENDERO DEL ECO","UMBRAL DEL GUARDIAN"];
 if(room==rm_alebrijes)global.mx_zone_names=["JARDIN DE COLORES","PASARELAS DEL VIENTO","COLUMNAS CELESTES","PORTAL ANCESTRAL","JARDINES LUMINOSOS","SENDERO DEL CRISTAL","CAMARA DE LOS SUENOS"];
 global.mx_grid_spans=[];global.mx_ladders=[];global.mx_checks=[];global.mx_required_enemies=0;
 if(!variable_global_exists("mx_help"))global.mx_help=true;
}
function mx_read_editor_room() {
 global.mx_grid_spans=[];global.mx_ladders=[];global.mx_checks=[];
 with(obj_solid)array_push(global.mx_grid_spans,[x,y,sprite_width,sprite_height,variable_instance_exists(id,"mx_material")?mx_material:0]);
 with(obj_ed_escalera)array_push(global.mx_ladders,[x+sprite_width/2,y,y+ladder_height]);
 with(obj_ed_guardado)array_push(global.mx_checks,[x+sprite_width/2,y+sprite_height]);
 global.mx_required_enemies=instance_number(obj_enemy);
 var _hero=instance_find(obj_player,0);if(instance_exists(_hero)){_hero.spawn_x=_hero.x;_hero.spawn_y=_hero.y;_hero.invuln=180;_hero.map_check=-1;}
 if(instance_exists(_hero)){
  if(variable_global_exists("mx_carry_coins"))global.coins=global.mx_carry_coins;
  if(variable_global_exists("mx_carry_mariachi"))_hero.mariachi_ready=global.mx_carry_mariachi;
 }
 with(obj_enemy)mx_enemy_balance();
 if(variable_global_exists("mx_resume") && global.mx_resume)mx_restore_session();global.mx_resume=false;
 mx_save_session();window_set_caption("Mexiverso - "+mx_level_title());
}
function mx_lucero_zone(_x,_y) {
 return clamp(floor(_x/max(1,room_width/7)),0,6);
}
// Sample inside atlas cells to prevent edges from neighboring materials bleeding in.
