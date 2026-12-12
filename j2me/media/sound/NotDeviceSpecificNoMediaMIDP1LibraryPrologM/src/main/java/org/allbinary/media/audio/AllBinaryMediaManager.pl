% Generated Code Do Not Modify

jclass('JcAllBinaryMediaManager', 'JObject', [], [], ['THIS' = null], 'org.allbinary.media.audio', class).

jmethod('JcAllBinaryMediaManager', s, jclinit, [],
    [nop,
        set(sf('JcAllBinaryMediaManager', 'THIS'), "AllBinaryMediaManagerNoMediaMIDP1")]).

    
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

    
jmethod('JcAllBinaryMediaManager', s, jm_createPlayerFromInputStream, [l_stream, l_type],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonString, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [fld(l_commonString, f_START), sf('JcAllBinaryMediaManager', 'THIS'), "creatPlayer(InputStream)"])),
        ret(sf('JcNoPlayer', 'NO_PLAYER'))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_createPlayer, [l_locator],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonString, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [fld(l_commonString, f_START), sf('JcAllBinaryMediaManager', 'THIS'), "creatPlayer(locator)"])),
        ret(sf('JcNoPlayer', 'NO_PLAYER'))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_playTone, [l_frequency, l_time, l_volume],
    [nop]).

    
jmethod('JcAllBinaryMediaManager', s, jm_getSupportedContentTypes, [l_protocol],
    [nop,
        ret(send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_getSupportedProtocols, [l_content_type],
    [nop,
        ret(send(scall('JcStringUtil', jm_getInstance, []), jm_getArrayInstance, []))]).

