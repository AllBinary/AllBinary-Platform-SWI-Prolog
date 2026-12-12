% Generated Code Do Not Modify

jclass('JcNullAudioFormat', 'JObject', [], [], ['NULL_AUDIO_FORMAT' = null], 'org.allbinary.media.audio', class).

jmethod('JcNullAudioFormat', s, jclinit, [],
    [nop,
        set(sf('JcNullAudioFormat', 'NULL_AUDIO_FORMAT'), new('JcAudioFormat', [fld(sf('JcAudioFormat', 'Encoding'), f_PCM_UNSIGNED), 0.0, 0, 0, 0, 0.0, false]))]).

jmethod('JcNullAudioFormat', s, jnew, [],
    [ret(alloc('JcNullAudioFormat', jinit_JcNullAudioFormat, [], false))]).

jmethod('JcNullAudioFormat', i, jinit_JcNullAudioFormat, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

