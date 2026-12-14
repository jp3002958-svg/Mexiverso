if(global.mx_in_arena){

 var _hero=instance_find(obj_player,0);_hero.spawn_x=_hero.x;_hero.spawn_y=_hero.y;_hero.invuln=120;
 if(variable_global_exists("mx_carry_mariachi"))_hero.mariachi_ready=global.mx_carry_mariachi;
 if(variable_global_exists("mx_carry_coins"))global.coins=global.mx_carry_coins;
 // A collectible remains available when retrying directly in the arena.
 if(!_hero.mariachi_ready){var _gift=instance_create_layer(210,580,"Instances",obj_poder);_gift.kind=3;}

 global.defeated=9;global.arena_intro=100;
 if(!variable_global_exists("mx_help"))global.mx_help=true;
 with(obj_enemy)mx_enemy_balance();
 if(variable_global_exists("mx_resume") && global.mx_resume)mx_restore_session();
 mx_charro_voice_start(variable_global_exists("mx_resume") && global.mx_resume);
 global.mx_resume=false;mx_save_session();window_set_caption("Mexiverso - Batalla de leyenda");exit;

}
if(mx_room_editable(room))mx_read_editor_room();
