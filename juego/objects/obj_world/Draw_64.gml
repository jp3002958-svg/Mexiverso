if(global.mx_ep_active){mx_epilogue_draw();exit;}
var _p=instance_find(obj_player,0);if(!instance_exists(_p)) exit;
if(mx_touch_visible()){
 draw_set_alpha(0.72);draw_set_color(make_color_rgb(19,19,33));draw_roundrect(11,10,270,67,false);draw_set_alpha(1);
 draw_sprite_ext(spr_ui_retrato,0,39,38,0.72,0.72,0,c_white,1);
 for(var _heart=0;_heart<5;_heart++)draw_sprite_ext(_heart<_p.hp?spr_ui_corazon:spr_ui_corazon_vacio,0,81+_heart*23,28,0.35,0.35,0,c_white,1);
 draw_sprite_ext(spr_ui_moneda,0,212,28,0.34,0.34,0,c_white,1);
 draw_set_color(c_white);draw_text_transformed(226,21,string(global.coins),0.78,0.78,0);
 draw_text_transformed(73,43,"Guardianes: "+string(global.defeated)+" / "+string(mx_room_editable(room)?global.mx_required_enemies:9),0.75,0.75,0);
}else{
draw_set_alpha(0.93);draw_set_color(make_color_rgb(24,23,32));draw_roundrect(12,12,410,104,false);draw_roundrect(653,12,948,92,false);draw_set_alpha(1);
draw_set_color(make_color_rgb(172,118,57));draw_roundrect(12,12,410,104,true);draw_roundrect(653,12,948,92,true);
draw_sprite_ext(spr_ui_retrato,0,56,57,1.12,1.12,0,c_white,1);
draw_set_color(make_color_rgb(255,215,134));draw_text(103,23,"XKAN  /  MEXIVERSO");
for(var _i=0;_i<5;++_i) draw_sprite_ext(_i<_p.hp ? spr_ui_corazon : spr_ui_corazon_vacio,0,115+_i*32,62,0.48,0.48,0,c_white,1);
draw_sprite_ext(spr_ui_moneda,0,302,62,0.43,0.43,0,c_white,1);draw_set_color(c_white);draw_text(322,54,string(global.coins));
draw_set_color(make_color_rgb(195,190,176));draw_text(105,84,"Guardianes: "+string(global.defeated)+" / "+string(mx_room_editable(room)?global.mx_required_enemies:9));
if(global.mx_help && !mx_touch_visible()) {draw_set_color(make_color_rgb(247,215,164));draw_text(670,24,"Mover: A/D o flechas");draw_text(670,45,"Espacio: salto   J/X: golpe");draw_text(670,66,"E: hablar/arco   M: mapa");}
}
var _zone=["PUEBLO DE SAN LUCERO","CAMINO DEL CHARRO","BOSQUE DEL NAHUAL","REINO DE ALEBRIJES"][global.mx_stage];
draw_set_halign(fa_center);draw_set_color(make_color_rgb(255,232,175));draw_text_transformed(530,29,mx_room_editable(room)?global.mx_zone_names[mx_lucero_zone(_p.x,_p.y+44)]:_zone,0.7,0.8,0);draw_set_halign(fa_left);
if(global.dialog_timer>0 && mx_touch_visible()){
 var _msg=global.dialog;
 if(global.dialog_name=="Guitarron del recuerdo")_msg="Toca MARIACHI para invocarlo o PINATA para atacar.";
 var _width=clamp(max(string_width(_msg),string_width(global.dialog_name))*0.75+30,280,500);
 var _leftx=480-_width/2;
 var _wrap=(_width-24)/0.75;
 var _boxh=33+ceil(0.75*string_height_ext(_msg,19,_wrap));
 var _yy=72;
 if(_p.y-camera_get_view_y(cam)<_yy+_boxh+15)_yy=330-_boxh;
 draw_set_alpha(0.83);draw_set_color(make_color_rgb(21,19,32));draw_roundrect(_leftx,_yy,_leftx+_width,_yy+_boxh,false);draw_set_alpha(1);
 draw_set_color(make_color_rgb(255,206,117));draw_text_transformed(_leftx+12,_yy+6,global.dialog_name,0.78,0.78,0);
 draw_set_color(c_white);draw_text_ext_transformed(_leftx+12,_yy+23,_msg,19,_wrap,0.75,0.75,0);
}else if (global.dialog_timer>0) {
 var _dialog_shift=mx_touch_visible()?-210:0;
 draw_set_alpha(0.96);draw_set_color(make_color_rgb(24,23,32));draw_roundrect(70,417+_dialog_shift,890,524+_dialog_shift,false);draw_set_alpha(1);
 draw_set_color(make_color_rgb(236,180,78));draw_roundrect(70,417+_dialog_shift,890,524+_dialog_shift,true);draw_text(92,432+_dialog_shift,global.dialog_name);
 draw_set_color(c_white);draw_text_ext(92,456+_dialog_shift,global.dialog,19,760);
} else if(!mx_touch_visible()) {
 draw_set_alpha(0.88);draw_set_color(make_color_rgb(24,23,32));draw_roundrect(175,495,785,531,false);draw_set_alpha(1);
 draw_set_color(make_color_rgb(255,223,155));draw_set_halign(fa_center);
 draw_text(480,506,global.mx_in_arena ? (global.mx_boss_down ? "Victoria! E en el arco para continuar" : "BATALLA DE JEFE: observa el aviso y esquiva") : (global.defeated>=(mx_room_editable(room)?global.mx_required_enemies:9) ? "E en el arco: entrar a la batalla del jefe" : "Derrota a los guardianes para abrir la arena"));draw_set_halign(fa_left);
}
if (_p.hp<=0 || global.won) {
 draw_set_alpha(0.93);draw_set_color(make_color_rgb(22,22,31));draw_roundrect(190,160,770,376,false);draw_set_alpha(1);
 draw_set_color(make_color_rgb(229,169,69));draw_roundrect(190,160,770,376,true);
 draw_sprite_ext(global.won ? spr_ui_sol : spr_ui_calavera_ui,0,480,205,0.8,0.8,0,c_white,1);
 draw_set_halign(fa_center);draw_set_color(make_color_rgb(255,222,153));draw_text_transformed(480,244,global.won ? "EL ALBA REGRESA" : "LA LUZ SE APAGA",1.5,1.5,0);
 draw_set_color(c_white);draw_text(480,297,global.won ? "Monedas recogidas: "+string(global.coins) : "Cuida tu distancia y golpea primero.");
 draw_text(480,337,mx_touch_visible()?"Toca REINTENTAR para volver a empezar":"Pulsa R para volver a empezar");draw_set_halign(fa_left);
}
draw_set_color(c_white);



if(global.mx_map && mx_room_editable(room) && !global.mx_map_boss){
 draw_set_color(make_color_rgb(12,18,29));draw_rectangle(0,0,960,540,false);
 draw_set_color(c_white);draw_text(24,22,mx_level_title());
 var _sx=910/room_width;var _sy=360/room_height;var _ox=24;var _oy=75;
 for(var _i=0;_i<array_length(global.mx_grid_spans);_i++){
  var _a=global.mx_grid_spans[_i];draw_set_color(make_color_rgb(155,172,180));
  draw_rectangle(_ox+_a[0]*_sx,_oy+_a[1]*_sy,_ox+(_a[0]+_a[2])*_sx,_oy+(_a[1]+_a[3])*_sy,false);
 }
 draw_set_color(c_yellow);
 for(var _i=0;_i<array_length(global.mx_ladders);_i++){var _a=global.mx_ladders[_i];draw_line(_ox+_a[0]*_sx,_oy+_a[1]*_sy,_ox+_a[0]*_sx,_oy+_a[2]*_sy);}
 draw_set_color(c_aqua);for(var _i=0;_i<array_length(global.mx_checks);_i++){var _a=global.mx_checks[_i];draw_circle(_ox+_a[0]*_sx,_oy+_a[1]*_sy,4,false);}
 draw_set_color(c_red);draw_circle(_ox+(_p.x+14)*_sx,_oy+(_p.y+44)*_sy,5,false);
 draw_set_color(c_orange);with(obj_enemy)draw_circle(_ox+(x+16)*_sx,_oy+(y+38)*_sy,3,false);
 draw_set_color(c_lime);with(obj_ed_puerta_jefe)draw_circle(_ox+(x+75)*_sx,_oy+(y+170)*_sy,5,true);
 draw_set_color(c_white);draw_text(24,470,"Rojo: tu | Amarillo: escalera | Azul: guardado | Naranja: enemigo | Verde: salida");
 draw_text(24,505,"M: volver | B: jefes | Arco del este: "+mx_boss_name(mx_stage_boss(global.mx_stage)));exit;
}
if(global.mx_map) {
 draw_set_color(make_color_rgb(12,12,23));draw_rectangle(0,0,960,540,false);
 draw_set_halign(fa_center);draw_set_color(c_yellow);draw_text(480,12,global.mx_map_boss ? "LEYENDAS DEL CODICE" : "MAPA DEL MEXIVERSO");
 draw_set_color(c_white);draw_text(480,36,"M: volver al juego   B: mapa / jefes");
 if(global.mx_map_boss) {
 draw_sprite_part_ext(spr_mapa_leyendas,0,0,65,1536,414,0,80,0.625,0.82,c_white,1);
 for(var _i=0;_i<4;++_i) {
 var _order=[1,0,2,3][_i];
 draw_set_color(_order<global.mx_stage || (_order==global.mx_stage && global.mx_boss_down) ? c_lime : (_order==global.mx_stage ? c_yellow : c_gray));
 draw_text(120+_i*240,440,_order<global.mx_stage || (_order==global.mx_stage && global.mx_boss_down) ? "DERROTADO" : (_order==global.mx_stage ? "JEFE ACTUAL" : "BLOQUEADO"));
 }
 } else {
 draw_sprite_part_ext(spr_mapa_leyendas,0,0,480,1536,544,0,80,0.625,0.625,c_white,1);
 var _nodes=[[750,640],[1045,649],[1320,671],[610,831]];
 for(var _i=0;_i<4;++_i) {
 var _nx=_nodes[_i][0]*0.625;var _ny=80+(_nodes[_i][1]-480)*0.625;
 draw_set_color(_i<global.mx_stage || (_i==global.mx_stage && global.mx_boss_down) ? c_lime : (_i==global.mx_stage ? c_yellow : c_gray));
 draw_circle(_nx,_ny,18,true);draw_circle(_nx,_ny,21,true);
 if(_i==global.mx_stage) {draw_triangle(_nx-6,_ny-32,_nx+6,_ny-32,_nx,_ny-23,false);}
 }
 draw_set_color(c_black);draw_roundrect(490,322,665,348,false);draw_roundrect(775,295,950,320,false);
 draw_set_color(c_white);draw_text(578,328,"6: NO DISPONIBLE");draw_text(862,300,"7: NO DISPONIBLE");
 draw_set_color(c_white);draw_text(480,438,"Pueblo y canales: primera zona  /  Amarillo: actual  /  Verde: completado");
 }
 draw_set_color(c_yellow);draw_text(480,475,"Ruta: Charro Negro > Llorona > Nahual > Alebrije Ancestral");
 draw_set_color(c_white);draw_text(480,504,"9 guardianes > E en el arco > arena del jefe > siguiente zona.");draw_set_halign(fa_left);
}

if(!global.mx_map && !mx_touch_visible()) {
 draw_set_color(c_black);draw_rectangle(12,110,410,152,false);draw_set_color(c_yellow);
 draw_text(22,115,"Q Pinata: "+(_p.pinata_cd==0 ? "LISTA" : string(ceil(_p.pinata_cd/60))+"s"));
 draw_text(22,133,!_p.mariachi_ready ? "Busca el guitarron para obtener F" : "F Mariachi: "+(_p.mariachi_cd==0 ? "LISTO" : string(ceil(_p.mariachi_cd/60))+"s"));draw_set_color(c_white);
}

if(!global.mx_map) {
 var _boss=noone;with(obj_enemy)if(is_boss)_boss=id;
 if(instance_exists(_boss) && abs(_p.x-_boss.x)<650) {
 draw_set_color(c_black);draw_roundrect(255,163,705,214,false);
 draw_set_halign(fa_center);draw_set_color(c_white);draw_text(480,168,mx_boss_name(_boss.art_kind));
 draw_set_color(make_color_rgb(71,19,32));draw_rectangle(275,192,685,204,false);draw_set_color(c_red);draw_rectangle(275,192,275+410*max(0,_boss.hp)/_boss.max_hp,204,false);
 draw_set_halign(fa_left);draw_set_color(c_white);
 }
}

if(global.arena_intro>0 && !charro_intro) {
 draw_set_alpha(0.85);draw_set_color(c_black);draw_rectangle(170,240,790,325,false);draw_set_alpha(1);
 draw_set_halign(fa_center);draw_set_color(c_yellow);draw_text(480,256,"BATALLA DE LEYENDA");draw_set_color(c_white);draw_text(480,290,mx_boss_name(mx_stage_boss(global.mx_stage)));draw_set_halign(fa_left);
}

mx_charro_voice_draw();
