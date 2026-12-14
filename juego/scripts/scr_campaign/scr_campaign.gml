/// @description Fuente unica del orden de niveles y jefes. stage usa indices 0..3.
function mx_stage_room(_stage) {return [Room1,rm_barranca,rm_templo,rm_alebrijes][clamp(_stage,0,3)];}
function mx_stage_arena(_stage) {return [rm_arena_charro,rm_arena_llorona,rm_arena_nahual,rm_arena_alebrije][clamp(_stage,0,3)];}
function mx_stage_boss(_stage) {return [1,0,2,3][clamp(_stage,0,3)];}
function mx_boss_name(_kind) {return ["LA LLORONA","EL CHARRO NEGRO","EL NAHUAL","ALEBRIJE ANCESTRAL"][clamp(_kind,0,3)];}
function mx_room_stage(_room) {
 for(var _i=0;_i<4;_i++)if(_room==mx_stage_room(_i) || _room==mx_stage_arena(_i))return _i;
 return 0;
}
function mx_room_is_arena(_room) {
 for(var _i=0;_i<4;_i++)if(_room==mx_stage_arena(_i))return true;
 return false;
}

/// Difficulty is a persistent player preference, including continued games.
function mx_difficulty(){
 if(!variable_global_exists("mx_difficulty")){
  ini_open("mexiverso_dificultad.ini");global.mx_difficulty=clamp(round(ini_read_real("juego","dificultad",1)),0,2);ini_close();
 }
 return global.mx_difficulty;
}
function mx_difficulty_set(_value){
 global.mx_difficulty=clamp(round(_value),0,2);
 ini_open("mexiverso_dificultad.ini");ini_write_real("juego","dificultad",global.mx_difficulty);ini_close();
}

function mx_room_editable(_room){return _room==Room1 || _room==rm_barranca || _room==rm_templo || _room==rm_alebrijes;}
function mx_level_title(){return ["PUEBLO DE SAN LUCERO","CANALES DE LA NIEBLA","BOSQUE DEL NAHUAL","REINO DE ALEBRIJES"][global.mx_stage];}

/// Apply after room instance creation has assigned boss identity and base HP.
function mx_enemy_balance(){
 if(balance_ready)return;
 var _base=is_boss?16+global.mx_stage*4:4;
 max_hp=max(1,round(_base*[0.5,1,1.35][mx_difficulty()]));
 hp=max_hp;balance_ready=true;
}
