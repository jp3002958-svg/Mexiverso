if(alebrije_minion)mx_alebrije_draw_minion();
if(nahual_minion)mx_nahual_draw_minion();
// Damped impact: compress, recoil, then ease back into the idle pose.
var _hit=hit_anim/24;
var _kick=hit_anim>18?(24-hit_anim)/6:hit_anim/18;
var _kindhit=clamp(art_kind,0,2);
var _recoil=sin(_kick*pi*0.5)*hit_power;
var _hx=hit_dir*_recoil*[5,7,4][_kindhit];
var _hy=-sin(_kick*pi)*[2,4,3][_kindhit];
var _angle=-hit_dir*_recoil*[13,18,21][_kindhit];
var _sx=1+0.12*_recoil;var _sy=1-0.10*_recoil;
var _spr=spr_guardian; if (art_kind==1) _spr=spr_alebrije; if (art_kind==2) _spr=spr_calavera;
var _frame=is_boss?(art_clock div 8) mod 4:floor(ai_anim) mod 4;
if(hit_anim>5 || stun>0)_frame=5;
if(!is_boss && !nahual_minion && !alebrije_minion) {
 if(hit_anim<=0 && stun<=0 && (ai_windup>0 || ai_recover>0 || ai_melee>0)) {
  var _kind=clamp(art_kind,0,2);
  var _pose=ai_windup>0 ? (ai_windup>19?0:(ai_windup>10?1:2)) : (ai_recover>14?3:(ai_recover>8?4:5));
  if(ai_melee>0)_pose=ai_melee>23?0:(ai_melee>18?2:(ai_melee>12?3:5));
  // Atlas cells have individually measured boundaries; feet remain fixed on the floor.
  var _columns=[0,298,594,890,1220,1494,1774];
  var _tops=[0,320,576];var _bottoms=[308,574,887];var _feet=[296,562,864];
  var _left=_columns[_pose];var _top=_tops[_kind];var _width=_columns[_pose+1]-_left;var _height=_bottoms[_kind]-_top;
  var _scale=[0.27,0.29,0.27][_kind];var _dir=ai_attack_facing;
  var _load=ai_windup>0?(28-ai_windup)/28:0;var _follow=ai_recover>0?sin(pi*(20-ai_recover)/20):0;
  var _lean=_dir*(-2*_load+3*_follow);var _anchor=[138,138,135,138,138,138][_pose];
  draw_sprite_part_ext(spr_enemigos_lanzamiento,0,_left,_top,_width,_height,x+16+_lean-_dir*_anchor*_scale,y+38-(_feet[_kind]-_top)*_scale,_dir*_scale,_scale,0==stun?c_white:make_color_rgb(255,210,160),1);
 } else draw_sprite_ext(_spr,_frame,x+16+_hx,y+38+_hy,facing*0.82*_sx,0.82*_sy,_angle,hit_anim>20?make_color_rgb(255,210,160):c_white,1);
}

if (hit_anim>18) draw_sprite_ext(spr_ui_impacto,0,x+16,y+12,0.5,0.5,art_clock*9,c_white,0.8);
draw_set_color(make_color_rgb(35,24,28));draw_rectangle(x-3,y-34,x+35,y-29,false);
draw_set_color(make_color_rgb(247,179,65));draw_rectangle(x-2,y-33,x-2+36*hp/max_hp,y-30,false);draw_set_color(c_white);

if(is_boss) {
 var _cellx=(art_kind mod 2)*768;var _celly=(art_kind div 2)*512;
 var _scale=0.21;var _sway=art_kind==0 || art_kind==3 ? sin(art_clock/12)*4 : 0;
 if(room==rm_arena_charro && art_kind==1 && instance_exists(obj_world)) {
  var _world=instance_find(obj_world,0);
  if(_world.charro_channel!=-1 && audio_is_playing(_world.charro_channel))_sway+=sin(current_time/120)*1.5;
 }
 if(art_kind==1){mx_charro_draw();}else if(art_kind==0){mx_llorona_draw();}else if(art_kind==2){mx_nahual_draw();}else if(art_kind==3){mx_alebrije_draw();}else{
 shader_set(sh_chroma);
 if(art_kind<3) {
 var _pose=boss_phase==2 ? (attack_pattern==0 && art_kind>=2 ? 2 : 3) : (boss_phase==1 ? 0 : ((art_clock div 18) mod 2));
 draw_sprite_part_ext(spr_combate_animado,0,_pose*384,(art_kind+2)*204.8,384,204.8,x+16-facing*92.16+_hx*0.6,y+38-98.3+_sway+_hy,facing*0.48,0.48,stun>12 ? c_red : c_white,1);
 } else draw_sprite_part_ext(spr_jefes_atlas,0,_cellx,_celly,768,512,x+16-facing*80.64+_hx*0.6,y+38-107.52+_sway+_hy,facing*_scale,_scale,stun>12 ? c_red : c_white,1);
 shader_reset();
 }
 draw_set_halign(fa_center);draw_set_color(c_yellow);
 if(boss_phase==1) draw_text(x+16,y-112,(art_kind==3 ? ["RAFAGA: ESQUIVA!","EMBESTIDA: MUEVETE!","INVOCA MINI ALEBRIJE!"][attack_pattern] : (art_kind==2 ? ["ZARPAZO: ALEJATE!","SALTO: ESQUIVA!","INVOCA UNA BESTIA!"][attack_pattern] : (attack_pattern==0 ? ["OLAS: SALTA!","EMBESTIDA!","SALTO SALVAJE!","SALTO Y RAFAGA!"][art_kind] : ["LLUVIA: MUEVETE!","LATIGAZO: SALTA!","RUGIDO: SALTA!","RAFAGA ARCOIRIS!"][art_kind]))));
 draw_set_halign(fa_left);draw_set_color(c_white);
}

if(is_boss && boss_phase==1 && attack_pattern==1 && art_kind==0) {draw_set_color(c_aqua);draw_set_alpha(0.35);for(var _i=-llorona_rain_radius;_i<=llorona_rain_radius;++_i){var _rainx=clamp(target_x+_i*96,40,room_width-40);draw_rectangle(_rainx-14,220,_rainx+14,620,false);}draw_set_alpha(1);draw_set_color(c_white);}

if(!is_boss && ai_release_flash>0) {
 var _kind=clamp(art_kind,0,2);var _col=[make_color_rgb(255,181,58),make_color_rgb(72,240,184),make_color_rgb(188,141,255)][_kind];
 var _ox=x+16+ai_attack_facing*[30,34,28][_kind];var _oy=y+[-4,12,-6][_kind];
 draw_set_color(_col);draw_set_alpha(ai_release_flash/8);draw_circle(_ox,_oy,3+(8-ai_release_flash)*1.8,true);
 for(var _i=0;_i<4;_i++){var _a=_i*90+art_clock*5;draw_line(_ox+lengthdir_x(4,_a),_oy+lengthdir_y(4,_a),_ox+lengthdir_x(11,_a),_oy+lengthdir_y(11,_a));}
 draw_set_alpha(1);draw_set_color(c_white);
}
