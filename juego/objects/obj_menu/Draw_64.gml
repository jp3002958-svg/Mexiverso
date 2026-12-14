var _filter=gpu_get_texfilter();gpu_set_texfilter(true);
draw_sprite_stretched(spr_menu_portada,0,0,0,960,540);gpu_set_texfilter(_filter);
draw_set_halign(fa_center);draw_set_valign(fa_middle);
if(page==0) {
 for(var _i=0;_i<4;_i++) {
  var _r=rects[_i];
  if(mx_touch_visible()){draw_set_color(make_color_rgb(35,22,24));draw_roundrect(_r[0],_r[1],_r[2],_r[3],false);draw_set_color(c_white);draw_text((_r[0]+_r[2])/2,(_r[1]+_r[3])/2,labels[_i]);}
  if(selected==_i) {draw_set_color(make_color_rgb(255,220,125));draw_rectangle(_r[0]-2,_r[1]-2,_r[2]+2,_r[3]+2,true);draw_text(_r[0]-9,(_r[1]+_r[3])/2,">");}
 }
 if(!mx_touch_visible()){draw_set_alpha(0.82);draw_set_color(c_black);draw_rectangle(235,495,725,538,false);draw_set_alpha(1);
 draw_set_color(make_color_rgb(248,221,159));draw_text(480,507,"Flechas + Enter / Raton para elegir");
 draw_text(480,527,"F8: animaciones   F10: tactil   F11: pantalla completa");}
}
if(page!=0) {
 draw_set_alpha(0.7);draw_set_color(c_black);draw_rectangle(0,0,960,540,false);draw_set_alpha(1);
 draw_set_color(make_color_rgb(18,23,34));draw_roundrect(225,170,735,515,false);draw_set_color(make_color_rgb(225,168,68));draw_roundrect(225,170,735,515,true);
 draw_text_transformed(480,207,page==5 ? "ELIGE DIFICULTAD" : (page==1 ? "CONFIGURACION" : (page==2 ? "CREDITOS" : (page==4 ? "SELECCIONAR PARTIDA" : "NUEVA PARTIDA"))),1.5,1.5,0);
 var _items=[];var _base=280;
 if(page==1) {
  _items=[mx_mobile()?"Pantalla: HORIZONTAL":"Pantalla completa: "+(window_get_fullscreen() ? "SI" : "NO"),"Ayuda en pantalla: "+(global.mx_help ? "SI" : "NO"),"Dificultad: "+["FACIL","MEDIO","IMPOSIBLE"][mx_difficulty()],"VOLVER"];
  draw_set_color(c_white);draw_text(480,248,"Preferencias guardadas automaticamente");
 }
 if(page==5){_items=["FACIL - mas tiempo para reaccionar","MEDIO - combate equilibrado","IMPOSIBLE - persecucion y punteria","VOLVER"];draw_set_color(c_white);draw_text(480,249,"Velocidad, reaccion y estrategia de los rivales");}
 if(page==2) {
  draw_set_color(c_white);draw_text(480,263,"MEXIVERSO  /  Raices de una leyenda");
  draw_text(480,301,"Concepto y referencias visuales: creador del proyecto");
  draw_text(480,329,"Programacion e integracion: asistencia de Codex");
  draw_text(480,357,"Sprites: arte generado a partir de tus referencias");
  draw_text(480,385,"Portada: imagen proporcionada por ti");
  _items=["VOLVER"];_base=440;
 }
 if(page==4) {_items=[has_save ? "CONTINUAR PARTIDA GUARDADA" : "SIN PARTIDA GUARDADA","NUEVA PARTIDA","VOLVER"];draw_set_color(c_white);draw_text(480,249,"Una partida guardada disponible por perfil.");}
 if(page==3) {draw_set_color(c_white);draw_text(480,249,"Esto reemplazara la partida guardada.");_items=["COMENZAR DE NUEVO","CANCELAR"];}
 for(var _i=0;_i<array_length(_items);++_i) {
  var _yy=_base+_i*55;draw_set_color(sub_selected==_i ? make_color_rgb(134,27,34) : make_color_rgb(35,39,49));draw_roundrect(280,_yy,680,_yy+50,false);
  draw_set_color(sub_selected==_i ? make_color_rgb(255,217,129) : c_white);draw_text(480,_yy+25,_items[_i]);
 }
}
draw_set_halign(fa_left);draw_set_valign(fa_top);draw_set_color(c_white);

draw_set_color(c_white);

