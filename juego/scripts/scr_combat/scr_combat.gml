/// @description Danio al jugador y reaccion unificada de enemigos. Ejecutar en la instancia receptora.
function mx_hurt(_amount, _from) {
 if (invuln > 0 || hp <= 0 || global.won) return;
 hp = max(0, hp - _amount); invuln = 65;
 knock = (x + 14 >= _from) ? 6 : -6; vel_y = -5;
}

// All player attacks share one visible impact and recovery sequence.
function mx_enemy_hit(_amount,_direction,_force,_stun) {
 if(hp<=0 || nahual_launch>0)return;
 hp=max(0,hp-_amount);
 if(hp>0)mx_enemy_sfx(2);
 hit_anim=24;hit_dir=_direction==0?-facing:sign(_direction);hit_power=clamp(_force/5,0.6,1.3);
 stun=max(stun,_stun);push=hit_dir*_force;
 if(!is_boss){vel_y=-3;ai_windup=0;ai_recover=0;ai_release_flash=0;}
}
