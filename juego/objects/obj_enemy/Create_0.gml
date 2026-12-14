vel_y=0; hp=4; stun=0; push=0; facing=-1;

art_clock=irandom(30); art_kind=0; death_clock=0;

is_boss=false; max_hp=4; boss_clock=0; boss_phase=0; boss_dir=-1;

attack_pattern=0;target_x=x;

ai_vx=0;ai_jump_cd=0;ai_shot_cd=irandom_range(90,150);ai_windup=0;ai_memory=0;ai_aim=0;ai_anim=0;

ai_recover=0;ai_attack_facing=facing;ai_release_flash=0;

hit_anim=0;hit_dir=1;hit_power=1;

sfx_last_time=-1000;sfx_last_variant=-1;

charro_vx=0;charro_stride=0;charro_whip_points=[];charro_whip_hit=false;

ai_melee=0;ai_melee_cd=0;ai_air_vx=0;

balance_ready=false;ai_reaction=0;ai_dodge_cd=0;boss_combo=false;

llorona_vx=0;

llorona_high=false;llorona_rain_radius=1;

nahual_minion=false;nahual_launch=0;nahual_from_x=x;nahual_from_y=y;nahual_to_x=x;nahual_summon_cd=90;nahual_spawn_x=x;nahual_leap_vx=0;nahual_hit=false;nahual_stride=0;

alebrije_minion=false;alebrije_summon_cd=90;alebrije_cycle=0;alebrije_target_y=y;alebrije_spawn_x=x;
