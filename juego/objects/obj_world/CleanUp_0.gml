// Liberar los recursos que pertenecen a esta instancia.
camera_destroy(cam);
mx_audio_stop();

mx_charro_voice_stop();

if(ep_voice!=-1)audio_stop_sound(ep_voice);global.mx_ep_active=false;
