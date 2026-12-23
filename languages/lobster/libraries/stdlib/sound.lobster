// plays a sound defined by a wav file (RAW or MS-ADPCM, any bitrate other than 22050hz 16bit will automatically be converted on first load). the default volume is the max volume (1.0) loops is the number of repeats to play (-1 repeats endlessly, omit for no repeats). prio is the priority of the sound which determines whether it can be deleted or not in case of too many play function calls (defaults to 0) returns the assigned channel number (1..8) or 0 on error
def play_wav(filename: string, loops: int = 0, prio: int = 0) -> int:

// loads a sound the same way play_sound does, but ahead of playback, to avoid any delays later. returns false on error
def load_wav(filename: string) -> int:

// plays a synth sound defined by a .sfs file (use http://www.drpetter.se/project_sfxr.html to generate these). the default volume is the max volume (1.0) loops is the number of repeats to play (-1 repeats endlessly, omit for no repeats). prio is the priority of the sound which determines whether it can be deleted or not in case of too many play function calls (defaults to 0) returns the assigned channel number (1..8) or 0 on error
def play_sfxr(filename: string, loops: int = 0, prio: int = 0) -> int:

// loads a sound the same way play_sfxr does, but ahead of playback, to avoid any delays later. returns false on error
def load_sfxr(filename: string) -> int:

// plays an ogg file. the default volume is the max volume (1.0) loops is the number of repeats to play (-1 repeats endlessly, omit for no repeats). prio is the priority of the sound which determines whether it can be deleted or not in case of too many play function calls (defaults to 0) returns the assigned channel number (1..8) or 0 on error
def play_ogg(filename: string, loops: int = 0, prio: int = 0) -> int:

// loads a sound the same way play_ogg does, but ahead of playback, to avoid any delays later. returns false on error
def load_ogg(filename: string) -> int:

// plays an audio stream which can be filled via put_audio_stream(). the default volume is the max volume (1.0) prio is the priority of the sound which determines whether it can be deleted or not in case of too many play function calls (defaults to 0) returns the assigned channel number (1..8) or 0 on error
def play_audio_stream(freq: int, channels: int, prio: int = 0) -> int:

// puts audio samples in range [-1.0,1.0] into an audio stream created with play_audio_stream().
def put_audio_stream(channel: int, data: [float]) -> int:

// returns whether the given channel has an audio stream
def has_audio_stream(channel: int) -> int:

// returns the number of samples available in the audio stream
def audio_stream_available(channel: int) -> int:

// provides the status of the specified sound channel. returns -1 on error or if the channel does not exist, 0 if the channel is free, 1 if it is playing, and 2 if the channel is active but paused.
def sound_status(channel: int) -> int:

// terminates a specific sound channel.
def sound_halt(channel: int):

// pauses the specified sound channel.
def sound_pause(channel: int):

// resumes a sound that was paused.
def sound_resume(channel: int):

// sets the channel volume in the range 0..1.
def sound_volume(channel: int, volume: float):

// sets the channel volume and panning according to sound in a game world relative to the listener.
def sound_position(channel: int, vecfromlistener: float3, listenerfwd: float3, attnscale: float):

// clears the channel position previously set by "sound_position"
def sound_no_position(channel: int):

// returns the length in seconds of the sound playing on this channel
def sound_time_length(channel: int) -> float:

// Queues up text for async text to speech output. Currently on: win32
def text_to_speech(text: string):

// Stops current text to speech output and clears queue
def text_to_speech_stop():

// plays music in many common formats (WAV, MP3, OGG, etc.). the default volume is the max volume (1.0) loops is the number of repeats to play (-1 repeats endlessly, omit for no repeats). returns the music id or 0 on error
def play_music(filename: string, loops: int = 0) -> int:

// plays music while fading in over ms milliseconds. See play_music for more info.
def play_music_fade_in(filename: string, ms: int, loops: int = 0) -> int:

// cross-fades new music with existing music over ms milliseconds. See play_music for more info.
def play_music_cross_fade(old_mus_id: int, new_filename: string, ms: int, loops: int = 0) -> int:

// fade out music over ms milliseconds.
def music_fade_out(mus_id: int, ms: int):

// stop music with the given id.
def music_halt(mus_id: int):

// pause music with the given id.
def music_pause(mus_id: int):

// resume music with the given id.
def music_resume(mus_id: int):

// set the music volume in the range 0..1.
def music_volume(mus_id: int, vol: float):

// returns whether the music with the given id has not yet finished. Paused music is still considered to be playing
def music_is_playing(mus_id: int) -> int:

// set the general music volume in the range 0..1.
def music_set_general_volume(vol: float):

// returns the available microphone devices as two lists: their ids (used with mic_start) and their names
def mic_devices() -> [int], [string]:

// start recording audio from the given device id, at the given frequency. Returns a mic_id.
def mic_start(id: int, freq: int) -> int:

// stop recording. Returns false if the mic_id is invalid
def mic_stop(id: int) -> int:

// gets audio sample data in float format from the given microphone device.
def mic_get(id: int) -> [float]:
