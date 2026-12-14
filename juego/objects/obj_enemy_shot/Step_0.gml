if(global.mx_map || global.arena_intro>0)exit;
var _p=instance_find(obj_player,0);if(!instance_exists(_p) || _p.hp<=0 || global.won){instance_destroy();exit;}
age++;life--;if(life<=0){instance_destroy();exit;}
if(power_kind==2)vy+=0.20;
var _steps=max(1,ceil(max(abs(vx),abs(vy))/3));
repeat(_steps) {
 x+=vx/_steps;y+=vy/_steps;
 if(collision_circle(x,y,5,obj_solid,false,true)){instance_destroy();exit;}
 if(collision_circle(x,y,7,obj_player,false,true)){with(_p)mx_hurt(1,other.x);instance_destroy();exit;}
}
