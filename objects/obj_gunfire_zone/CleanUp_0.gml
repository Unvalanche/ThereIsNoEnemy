// Stop the loop ourselves rather than rely on audio_emitter_free to do it.
if (gunfire_id != -1) audio_stop_sound(gunfire_id);
audio_emitter_free(emitter);
