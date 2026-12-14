/// @description Dibuja materiales con relieve; no modifica colisiones ni instancias.
function mx_relief(_material,_x,_y,_w,_h,_shade) {
 var _cw=sprite_get_width(spr_lucero_relieve)/4;var _ch=sprite_get_height(spr_lucero_relieve)/2;
 var _sx=(_material mod 4)*_cw+2;var _sy=(_material div 4)*_ch+2;var _sw=_cw-4;var _sh=_ch-4;
 // One large stone per physical block, rather than a miniature wall in every tile.
 if(_w==32 && _h==32) {
  if(_material==0 || _material==5){_sx+=_cw*0.34;_sy+=_ch*0.035;_sw=_cw*0.30;_sh=_ch*0.19;}
  else if(_material==1){_sh=_ch*0.20;}
  else if(_material==2){_sw=_cw*0.49;_sh=_ch*0.49;}
  else if(_material==4){_sw=_cw*0.5;_sh=_ch*0.5;}
 }
 draw_sprite_part_ext(spr_lucero_relieve,0,_sx,_sy,_sw,_sh,_x,_y,_w/_sw,_h/_sh,_shade,1);
}
