% Generated Code Do Not Modify

jclass('JcAllBinaryMediaManager', 'JObject', [], [], ['THIS' = null, 'CREATE_PLAYER' = null], 'org.allbinary.media.audio', class).

jmethod('JcAllBinaryMediaManager', s, jclinit, [],
    [nop,
        set(sf('JcAllBinaryMediaManager', 'THIS'), "AllBinaryMediaManagerPC"),
        set(sf('JcAllBinaryMediaManager', 'CREATE_PLAYER'), "createPlayer")]).

    
jmethod('JcAllBinaryMediaManager', s, jnew, [],
    [ret(alloc('JcAllBinaryMediaManager', jinit_JcAllBinaryMediaManager, [], false))]).

jmethod('JcAllBinaryMediaManager', i, jinit_JcAllBinaryMediaManager, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_isMuted, [],
    [nop,
        ret(false)]).

    
jmethod('JcAllBinaryMediaManager', s, jm_setMuted, [l_aMuted],
    [nop]).

    
jmethod('JcAllBinaryMediaManager', s, jm_update, [],
    [nop,
        ret(true)]).

    
jmethod('JcAllBinaryMediaManager', s, jm_init, [l_soundsFactoryInterface],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonString, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [fld(l_commonString, f_START), sf('JcAllBinaryMediaManager', 'THIS'), fld(l_commonString, f_INIT)])),
        do(send(scall('JcProgressCanvasFactory', jm_getInstance, []), jm_addNormalPortion, [50, "Media Manager"])),
        do(send(new('JcSounds', [l_soundsFactoryInterface]), jm_init, []))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_shutdown, [l_soundsFactoryInterface],
    [nop,
        do(send(new('JcSounds', [l_soundsFactoryInterface]), jm_stopAll, [])),
        do(send(new('JcSounds', [l_soundsFactoryInterface]), jm_closeAll, [])),
        do(send(scall('JcTsUtil', jm_getInstance, []), jm_gc, []))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_createPlayer, [l_resource],
    [nop,
        if(send(l_resource, jm_startsWith, [sf('JcManager', 'TONE_DEVICE_LOCATOR')]), [
            ret(scall('JcAllBinaryMediaManager', jm_createPlayerFromInputStream, [new('JcByteArrayInputStream', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY)]), send(fld(scall('JcAudioContentTypeDataFactory', jm_getInstance, []), f_MIME_AUDIO_TONE), jm_getName, [])]))], [
            if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcGameFeatureFactory', jm_getInstance, []), f_SOUND)]), [
            try([
                local(l_inputStream, send(scall('JcResourceUtil', jm_getInstance, []), jm_getResourceAsStream, [l_resource])),
                local(l_bufferedInputStream, new('JcBufferedInputStream', [l_inputStream])),
                ret(new('JcPCClipWavPlayer', [l_bufferedInputStream]))], [c(['JcException'], l_e, [
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                local(l_commonString, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonString, f_EXCEPTION), sf('JcAllBinaryMediaManager', 'THIS'), sf('JcAllBinaryMediaManager', 'CREATE_PLAYER'), l_e])),
                ret(sf('JcNoPlayer', 'NO_PLAYER'))])], none)], [
            ret(sf('JcNoPlayer', 'NO_PLAYER'))])])]).

    
jmethod('JcAllBinaryMediaManager', s, jm_createPlayerFromInputStream, [l_stream, l_type],
    [nop,
        throw(new('JcMediaException', ["No Impl"]))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_playTone, [l_frequency, l_time, l_volume],
    [nop,
        throw(new('JcMediaException', ["No Impl"]))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_isInitialized, [],
    [nop,
        ret(true)]).

