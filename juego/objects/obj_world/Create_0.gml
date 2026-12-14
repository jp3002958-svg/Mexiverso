mx_controls_init();
mx_epilogue_init();
mx_charro_voice_init();
mx_audio_start();
global.mx_in_arena=mx_room_is_arena(room);
global.arena_intro=0;
global.mx_stage=mx_room_stage(room);global.mx_map_boss=false; global.mx_map=false; global.mx_boss_down=false;
global.defeated=0; global.won=false; global.coins=0; global.dialog=""; global.dialog_name=""; global.dialog_timer=0; art_clock=0; gpu_set_texfilter(false);
game_set_speed(60,gamespeed_fps); display_set_gui_size(960,540);
view_enabled=true; view_visible[0]=true;
view_wport[0]=960; view_hport[0]=540; if(!mx_mobile())window_set_size(960,540); surface_resize(application_surface,960,540);
cam=camera_create_view(0,100,960,540,0,noone,-1,-1,0,0); view_camera[0]=cam;
function platform(_x,_y,_w,_h) {
 var _s=instance_create_layer(_x,_y,"Instances",obj_solid); _s.image_xscale=_w/32; _s.image_yscale=_h/32;
}
if(global.mx_in_arena)exit;

if(mx_room_editable(room)) {mx_build_lucero_grid();exit;}
platform(0,620,760,180); platform(880,620,690,180); platform(1710,620,1250,180);
platform(270,510,160,24); platform(510,420,150,24); platform(735,510,185,24);
platform(1100,500,170,24); platform(1410,540,130,24); platform(1550,475,170,24);
platform(1870,510,180,24); platform(2140,420,180,24); platform(2440,520,170,24);
instance_create_layer(90,550,"Instances",obj_player);
instance_create_layer(480,565,"Instances",obj_enemy);
instance_create_layer(1040,565,"Instances",obj_enemy);
instance_create_layer(1320,565,"Instances",obj_enemy);
instance_create_layer(1940,455,"Instances",obj_enemy);
instance_create_layer(2460,565,"Instances",obj_enemy);


var _num=0;with(obj_enemy) {art_kind=_num mod 3;_num+=1;}
function villager(_x,_art,_who,_words) {
 var _v=instance_create_layer(_x,620,"Instances",obj_npc);_v.art=_art;_v.who=_who;_v.words=_words;
}
villager(180,spr_ixtli,"Ixtli","Xkan, una pagina del Codice espera tras el arco. Vence al jefe y a sus guardianes. M: mapa.");
villager(55,spr_campesino,"Campesino","Suelta Espacio antes para hacer un salto corto.");
villager(650,spr_vendedora,"Vendedora","Las monedas esperan arriba. Las plataformas tambien son caminos.");
villager(1450,spr_anciana,"Anciana","La luz de este brasero te devolvera la vida una vez.");
villager(2660,spr_nino,"Nino","Vence al jefe y a los guardianes. Pulsa E junto al arco para avanzar.");
var _coins=[[320,475],[375,475],[540,385],[600,385],[790,475],[1150,465],[1210,465],[1470,505],[1600,440],[1650,440],[1920,475],[1980,475],[2190,385],[2250,385],[2490,485]];
for(var _i=0;_i<array_length(_coins);++_i) instance_create_layer(_coins[_i][0],_coins[_i][1],"Instances",obj_pickup);


// Each region has a different traversable layout; the eastern arena is flat.
if(global.mx_stage>0) {
 with(obj_solid) instance_destroy();
 if(global.mx_stage==1) {
 platform(0,620,620,180);platform(760,620,650,180);platform(1570,620,1390,180);
 platform(350,530,150,24);platform(560,455,150,24);platform(745,385,160,24);
 platform(985,490,160,24);platform(1240,520,160,24);platform(1390,450,190,24);platform(1710,520,180,24);
 } else {
 platform(0,620,530,180);platform(680,620,650,180);platform(1490,620,1470,180);
 platform(280,530,150,24);platform(485,445,190,24);platform(715,360,160,24);
 platform(960,460,160,24);platform(1210,530,160,24);platform(1330,450,210,24);platform(1660,520,200,24);
 }
 with(obj_enemy) instance_destroy();
 var _ex=[400,900,1150,1730,1950];
 for(var _i=0;_i<5;++_i) {var _e=instance_create_layer(_ex[_i],550,"Instances",obj_enemy);_e.art_kind=(global.mx_stage+_i) mod 3;}
 with(obj_pickup) instance_destroy();
 with(obj_solid) if(y<600) {instance_create_layer(x+40,y-35,"Instances",obj_pickup);instance_create_layer(x+95,y-35,"Instances",obj_pickup);}
 with(obj_npc) {if(who=="Ixtli") words="M abre el mapa. El jefe protege el arco del este. Observa su aviso antes de atacar.";}
}
// Long second act: ground gaps, upper coin routes and a safe boss arena.
platform(2960,620,440,180);platform(3520,620,620,180);platform(4290,620,1110,180);
platform(3150,520,180,24);platform(3380,450,180,24);platform(3600,370,180,24);
platform(3880,510,180,24);platform(4090,450,220,24);platform(4420,520,170,24);
for(var _i=0;_i<4;++_i) {var _e=instance_create_layer(3100+_i*430,560,"Instances",obj_enemy);_e.art_kind=(_i+global.mx_stage) mod 3;}
var _extra_coins=[[3200,485],[3270,485],[3420,415],[3500,415],[3640,335],[3720,335],[3920,475],[4000,475],[4130,415],[4230,415]];
for(var _i=0;_i<array_length(_extra_coins);++_i)instance_create_layer(_extra_coins[_i][0],_extra_coins[_i][1],"Instances",obj_pickup);
var _gift=instance_create_layer(300,580,"Instances",obj_poder);_gift.kind=3;
with(obj_npc) {if(who=="Ixtli")words="Q: pinata de confeti. Recoge el guitarron para invocar al mariachi con F. Libera la pagina de la leyenda.";if(who=="Nino")x=5070;}
if(global.mx_stage==3) {platform(4600,495,160,24);platform(4910,450,160,24);}
window_set_caption("Mexiverso - Cuatro leyendas del Codice");
if(!variable_global_exists("mx_help"))global.mx_help=true;
if(variable_global_exists("mx_resume") && global.mx_resume) mx_restore_session();
global.mx_resume=false;
mx_save_session();

