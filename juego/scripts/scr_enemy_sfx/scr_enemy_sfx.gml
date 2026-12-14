/// @description Efectos de enemigos comunes. Contexto: obj_enemy. Eventos: 0 contacto, 1 disparo, 2 golpe recibido, 3 derrota.
function mx_enemy_sfx(_event) {
 if(is_boss)return;
 var _kind=clamp(art_kind,0,2);var _group=-1;
 if(_event==0)_group=[0,2,4][_kind];
 if(_event==1)_group=[0,3,4][_kind];
 if(_event==2 && _kind==0)_group=1;
 if(_event==3)_group=[1,-1,5][_kind];
 if(_group<0)return;
 var _player=instance_find(obj_player,0);if(!instance_exists(_player))return;
 var _distance=point_distance(x,y,_player.x,_player.y);if(_distance>720)return;
 if(_event!=3 && current_time-sfx_last_time<130)return;
 var _active=0;
 for(var _i=array_length(global.mx_enemy_sfx_channels)-1;_i>=0;_i--){
  if(audio_is_playing(global.mx_enemy_sfx_channels[_i]))_active++;
  else array_delete(global.mx_enemy_sfx_channels,_i,1);
 }
 if(_active>=6)return;
 var _sounds=[[snd_guardia_golpe_01,snd_guardia_golpe_02,snd_guardia_golpe_03],[snd_guardia_choque_metal_01,snd_guardia_choque_metal_02,snd_guardia_choque_metal_03],[snd_alebrije_zarpazo_01,snd_alebrije_zarpazo_02,snd_alebrije_zarpazo_03],[snd_alebrije_ataque_magico_01,snd_alebrije_ataque_magico_02,snd_alebrije_ataque_magico_03],[snd_esqueleto_ataque_01,snd_esqueleto_ataque_02,snd_esqueleto_ataque_03],[snd_esqueleto_derrumbe_01,snd_esqueleto_derrumbe_02,snd_esqueleto_derrumbe_03]];
 var _choice=irandom(2);if(_choice==sfx_last_variant)_choice=(_choice+1+irandom(1)) mod 3;
 sfx_last_variant=_choice;sfx_last_time=current_time;
 var _channel=audio_play_sound(_sounds[_group][_choice],4,false);
 audio_sound_gain(_channel,0.55*clamp(1-_distance/850,0.15,1),0);
 array_push(global.mx_enemy_sfx_channels,_channel);
}
