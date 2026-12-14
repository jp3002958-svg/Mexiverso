var _w=display_get_gui_width();var _h=display_get_gui_height();
var _ui=min(_w/960,_h/640);var _pad=30*_ui;
draw_set_alpha(1);draw_set_color(make_color_rgb(6,8,15));draw_rectangle(0,0,_w,_h,false);
var _elapsed=max(0,visual_position-story_starts[scene]);
var _progress=clamp(_elapsed/(story_duration[scene]/60),0,1);
var _accent=(scene>=3 && scene<=6)?make_color_rgb(145,102,195):make_color_rgb(233,173,70);
var _art_h=_h-150*_ui;
var _old=gpu_get_texfilter();gpu_set_texfilter(true);
var _blend=clamp(_elapsed/0.7,0,1);_blend=_blend*_blend*(3-2*_blend);
// Hold the outgoing frame behind the incoming one instead of cutting to black.
if(scene>0 && _blend<1)story_draw_panel(scene-1,1,1,_w,_art_h,_pad);
story_draw_panel(scene,_progress,_blend,_w,_art_h,_pad);
gpu_set_texfilter(_old);
draw_set_alpha(1);draw_set_color(_accent);draw_line_width(_pad,_art_h,_w-_pad,_art_h,2*_ui);
draw_set_color(c_white);draw_text_ext_transformed(_pad,_art_h+16*_ui,words[scene],24,(_w-2*_pad)/_ui,_ui,_ui,0);
draw_set_color(make_color_rgb(50,45,55));draw_rectangle(_pad,_h-48*_ui,_w-_pad,_h-45*_ui,false);
draw_set_color(_accent);draw_rectangle(_pad,_h-48*_ui,_pad+(_w-2*_pad)*_progress,_h-45*_ui,false);
draw_text_transformed(_pad,_h-31*_ui,string(scene+1)+" / "+string(array_length(story_starts)),_ui,_ui,0);
draw_set_halign(fa_right);draw_text_transformed(_w-_pad,_h-31*_ui,"A: "+(auto_play?"pausar":"continuar")+"   V: sonido   F11: pantalla   Esc: omitir",_ui,_ui,0);draw_set_halign(fa_left);
