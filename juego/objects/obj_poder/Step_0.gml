if(variable_global_exists("mx_paused") && global.mx_paused)exit;
if(global.mx_map || global.won || global.arena_intro>0) exit;
var _p=instance_find(obj_player,0);if(!instance_exists(_p)||_p.hp<=0)exit;
age+=1;
if(kind==3) {
 if(point_distance(x,y,_p.x+14,_p.y+20)<55) {_p.mariachi_ready=true;global.dialog_name="Guitarron del recuerdo";global.dialog="Has encontrado al mariachi aliado! F lo invoca; Q lanza una pinata.";global.dialog_timer=300;instance_destroy();}
 exit;
}
life-=1;
if(kind==0) {
 x+=vx;vy+=0.24;y+=vy;
 if(life<=0||collision_circle(x,y,16,obj_enemy,false,true)||collision_circle(x,y,12,obj_solid,false,true)) {
 with(obj_enemy) if(point_distance(x+16,y+20,other.x,other.y)<110) {mx_enemy_hit(3,sign(x-other.x),4,24);}
 kind=4;life=22;age=0;
 }
} else if(kind==1) {
 var _oldx=x;var _oldy=y;
 x=lerp(x,_p.x-45*_p.facing,0.10);y=lerp(y,_p.y+44,0.35);
 var _enemy=instance_nearest(x,y,obj_enemy);
 var _playing=instance_exists(_enemy) && point_distance(x,y,_enemy.x,_enemy.y)<260;
 var _state=abs(_p.vel_y)>1 ? 3 : (_playing ? 2 : (abs(x-_oldx)>0.4 ? 1 : 0));
 if(_state!=mariachi_state) {mariachi_state=_state;mariachi_clock=0;mariachi_attack_tick=0;}
 if(_playing && mariachi_attack_tick<12) {if(abs(_enemy.x-x)>10)mariachi_facing=sign(_enemy.x-x);}
 else if(!_playing && abs(x-_oldx)>0.4)mariachi_facing=sign(x-_oldx);
 mariachi_pulse=max(0,mariachi_pulse-1);
 if(_state==2) {
  mariachi_attack_tick=(mariachi_attack_tick+1) mod 40;
  mariachi_clock=mariachi_attack_tick*6/40;
  // The strike, golden wave and damage share the same animation frame.
  if(mariachi_attack_tick==14) {
   mariachi_pulse=24;mariachi_wave_x=x;mariachi_wave_y=y-43;mariachi_wave_dir=mariachi_facing;
   with(obj_enemy)if(point_distance(x,y,other.x,other.y)<260 && (x-other.x)*other.mariachi_facing>=-24) {mx_enemy_hit(1,other.mariachi_facing,2,12);}
  }
 } else mariachi_clock+=(_state==1?clamp(abs(x-_oldx)*2+7,9,16):7)/60;
} else if(kind==2) {
 x+=vx;y+=vy;
 if((llorona_fx>0 || alebrije_fx) && collision_circle(x,y,10,obj_solid,false,true)){instance_destroy();exit;}
 if(point_distance(x,y,_p.x+14,_p.y+22)<29) {with(_p)mx_hurt(1,other.x);instance_destroy();}
}
if(life<=0)instance_destroy();
