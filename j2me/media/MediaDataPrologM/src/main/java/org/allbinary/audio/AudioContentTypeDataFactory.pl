% Generated Code Do Not Modify

jclass('JcAudioContentTypeDataFactory', 'JObject', [], [f_MIME_AUDIO_TONE = null, f_MIME_AUDIO_AMR = null, f_MIME_AUDIO_AMR_WB = null, f_MIME_AUDIO_WAV = null, f_MIME_AUDIO_MIDI = null, f_MIME_AUDIO_SP_MIDI = null], ['instance' = null], 'org.allbinary.audio', class).

jmethod('JcAudioContentTypeDataFactory', s, jclinit, [],
    [nop,
        set(sf('JcAudioContentTypeDataFactory', 'instance'), new('JcAudioContentTypeDataFactory', []))]).

    
jmethod('JcAudioContentTypeDataFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAudioContentTypeDataFactory', 'instance'))]).

    
jmethod('JcAudioContentTypeDataFactory', s, jnew, [],
    [ret(alloc('JcAudioContentTypeDataFactory', jinit_JcAudioContentTypeDataFactory, [], false))]).

jmethod('JcAudioContentTypeDataFactory', i, jinit_JcAudioContentTypeDataFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MIME_AUDIO_TONE), new('JcAudioContentTypeData', ["audio/x-tone-seq"])),
        set(fld(this, f_MIME_AUDIO_AMR), new('JcAudioContentTypeData', ["audio/amr"])),
        set(fld(this, f_MIME_AUDIO_AMR_WB), new('JcAudioContentTypeData', ["audio/amr-wb"])),
        set(fld(this, f_MIME_AUDIO_WAV), new('JcAudioContentTypeData', ["audio/x-wav"])),
        set(fld(this, f_MIME_AUDIO_MIDI), new('JcAudioContentTypeData', ["audio/midi"])),
        set(fld(this, f_MIME_AUDIO_SP_MIDI), new('JcAudioContentTypeData', ["audio/sp-midi"]))]).

