global.bgm = undefined;

#macro BGM_FADEOUT_TIME_DEFAULT 60*2 // 2 seconds
#macro BGM_PRIORITY 100
#macro SFX_PRIORITY 0

function background_music_play(_audio_asset, _fade_out_time = BGM_FADEOUT_TIME_DEFAULT){
	if !is_undefined(global.bgm) {
		audio_sound_gain(global.bgm, 0, BGM_FADEOUT_TIME_DEFAULT)	
	}
	
	global.bgm = audio_play_sound(_audio_asset, BGM_PRIORITY, true);
}