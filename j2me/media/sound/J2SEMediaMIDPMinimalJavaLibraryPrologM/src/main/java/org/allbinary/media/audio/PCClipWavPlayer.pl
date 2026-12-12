% Generated Code Do Not Modify

jclass('JcPCClipWavPlayer', 'JcBasicPlayer', ['JcLineListener'], [f_logUtil = null, f_audioInputStream = null, f_clip = null], [], 'org.allbinary.media.audio', class).

jmethod('JcPCClipWavPlayer', s, jclinit, [],
    [nop,
        do(scall('JcBasicPlayer', jclinit, []))]).

    
jmethod('JcPCClipWavPlayer', s, jnew, [l_inputStream],
    [ret(alloc('JcPCClipWavPlayer', jinit_JcPCClipWavPlayer, [l_inputStream], false))]).

jmethod('JcPCClipWavPlayer', i, jinit_JcPCClipWavPlayer, [l_inputStream],
    [nop,
        do(nv(this, 'JcBasicPlayer', jinit_JcBasicPlayer, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_audioInputStream, new('JcAudioInputStream', [new('JcByteArrayInputStream', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY)]), sf('JcNullAudioFormat', 'NULL_AUDIO_FORMAT'), 0])),
        local(l_clip, new('JcNullClip', [])),
        try([
            set(l_audioInputStream, scall('JcAudioSystem', jm_getAudioInputStream, [l_inputStream])),
            set(l_clip, send(this, jm_create, [l_audioInputStream])),
            if(eq(l_clip, null), [
                do(send(fld(this, f_logUtil), jm_put, ["Clip was null", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), new('JcException', [])])),
                throw(new('JcRuntimeException', []))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))])], none),
        set(fld(this, f_audioInputStream), l_audioInputStream),
        set(fld(this, f_clip), l_clip)]).

    
jmethod('JcPCClipWavPlayer', i, jm_close, [],
    [nop,
        do(send(scall('JcMusicThreadPool', jm_getInstance, []), jm_runTask, [anon(1, 'JcAnon_org_allbinary_media_audio_PCClipWavPlayer_1', 'JcARunnable', [], [m(jm_run, [], [nop,
                try([
                    do(send(this, jm_close2, []))], [c(['JcException'], l_e, [
                    do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(1), fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)])], [])]))]).

    
jmethod('JcPCClipWavPlayer', i, jm_close2, [],
    [nop,
        do(send(fld(this, f_clip), jm_drain, [])),
        do(send(fld(this, f_clip), jm_flush, [])),
        do(send(fld(this, f_clip), jm_close, []))]).

    
jmethod('JcPCClipWavPlayer', i, jm_getContentType, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcPCClipWavPlayer', i, jm_start, [],
    [nop,
        do(send(scall('JcMusicThreadPool', jm_getInstance, []), jm_runTask, [anon(2, 'JcAnon_org_allbinary_media_audio_PCClipWavPlayer_2', 'JcARunnable', [], [m(jm_run, [], [nop,
                try([
                    do(send(this, jm_start2, []))], [c(['JcException'], l_e, [
                    do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(2), fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)])], [])]))]).

    
jmethod('JcPCClipWavPlayer', i, jm_start2, [],
    [nop,
        do(send(fld(this, f_clip), jm_setFramePosition, [0])),
        do(send(fld(this, f_clip), jm_loop, [send(this, jm_getLoopCount, [])])),
        do(send(fld(this, f_clip), jm_start, [])),
        do(sup(this, 'JcBasicPlayer', jm_start, []))]).

    
jmethod('JcPCClipWavPlayer', i, jm_create, [l_audioInputStream],
    [nop,
        local(l_clip, scall('JcAudioSystem', jm_getClip, [])),
        do(send(l_clip, jm_addLineListener, [this])),
        do(send(l_clip, jm_open, [l_audioInputStream])),
        ret(l_clip)]).

    
jmethod('JcPCClipWavPlayer', i, jm_stop, [],
    [nop,
        do(send(scall('JcMusicThreadPool', jm_getInstance, []), jm_runTask, [anon(3, 'JcAnon_org_allbinary_media_audio_PCClipWavPlayer_3', 'JcARunnable', [], [m(jm_run, [], [nop,
                try([
                    do(send(this, jm_stop2, []))], [c(['JcException'], l_e, [
                    do(scall('JcPreLogUtil', jm_putOE, [fld(fld(this, f_commonStrings), f_EXCEPTION), ja(3), fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)])], [])]))]).

    
jmethod('JcPCClipWavPlayer', i, jm_stop2, [],
    [nop,
        do(send(fld(this, f_clip), jm_stop, [])),
        do(sup(this, 'JcBasicPlayer', jm_stop, []))]).

    
jmethod('JcPCClipWavPlayer', i, jm_getControl, [l_controlType],
    [nop,
        ret(new('JcNullControl', []))]).

    
jmethod('JcPCClipWavPlayer', i, jm_getControls, [],
    [nop,
        ret(newarr([0], null))]).

    
jmethod('JcPCClipWavPlayer', i, jm_setVolume, [l_leftVolume, l_rightVolume],
    [nop,
        do(send(this, jm_setVolumeF, [bin(d, div, conv(d, l_leftVolume), 100.0)]))]).

    
jmethod('JcPCClipWavPlayer', i, jm_getVolume, [],
    [nop,
        local(l_masterGainFloatControl, send(fld(this, f_clip), jm_getControl, [fld(sf('JcFloatControl', 'Type'), f_MASTER_GAIN)])),
        ret(conv(d, rt(math_pow, [10.0, bin(d, div, send(l_masterGainFloatControl, jm_getValue, []), 20.0)])))]).

    
jmethod('JcPCClipWavPlayer', i, jm_setVolumeF, [l_volume],
    [nop,
        if(or(cmp(lt, l_volume, 0.0), cmp(gt, l_volume, 1.0)), [
            throw(new('JcIllegalArgumentException', [cat(str("Volume: "), fstr(l_volume))]))], []),
        local(l_masterGainFloatControl, send(fld(this, f_clip), jm_getControl, [fld(sf('JcFloatControl', 'Type'), f_MASTER_GAIN)])),
        do(send(l_masterGainFloatControl, jm_setValue, [bin(d, mul, 20.0, conv(d, rt(math_log10, [l_volume])))]))]).

    
jmethod('JcPCClipWavPlayer', i, jm_getDuration, [],
    [nop,
        ret(bin(l, div, send(fld(this, f_clip), jm_getMicrosecondLength, []), 1000))]).

    
jmethod('JcPCClipWavPlayer', i, jm_update, [l_event],
    [nop,
        if(send(send(l_event, jm_getType, []), jm_equals, [fld(sf('JcLineEvent', 'Type'), f_STOP)]), [
            local(l_size, send(fld(this, f_listenersList), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_listener, send(fld(this, f_listenersList), jm_get, [l_size])),
                do(send(l_listener, jm_playerUpdate, [this, sf('JcPlayerListener', 'END_OF_MEDIA'), null]))])], [])]).

jclass('JcAnon_org_allbinary_media_audio_PCClipWavPlayer_1', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.media.audio', anonymous).

jclass('JcAnon_org_allbinary_media_audio_PCClipWavPlayer_2', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.media.audio', anonymous).

jclass('JcAnon_org_allbinary_media_audio_PCClipWavPlayer_3', 'JcARunnable', [], [jcap = []], [], 'org.allbinary.media.audio', anonymous).

