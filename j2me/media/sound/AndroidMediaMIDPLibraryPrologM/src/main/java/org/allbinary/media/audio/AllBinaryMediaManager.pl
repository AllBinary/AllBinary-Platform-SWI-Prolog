% Generated Code Do Not Modify

jclass('JcAllBinaryMediaManager', 'JObject', [], [], ['THIS' = null, 'mostUsedTotal' = 0], 'org.allbinary.media.audio', class).

jmethod('JcAllBinaryMediaManager', s, jclinit, [],
    [nop,
        set(sf('JcAllBinaryMediaManager', 'THIS'), "AllBinaryMediaManagerAndroid"),
        set(sf('JcAllBinaryMediaManager', 'mostUsedTotal'), 0)]).

    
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
        do(scall('JcAllBinaryMediaManager', jm_shutdown, [l_soundsFactoryInterface])),
        do(send(scall('JcProgressCanvasFactory', jm_getInstance, []), jm_addNormalPortion, [50, "Media Manager"])),
        do(send(scall('JcTsUtil', jm_getInstance, []), jm_gc, [])),
        do(send(new('JcSounds', [l_soundsFactoryInterface]), jm_init, [])),
        do(send(l_logUtil, jm_putF, [fld(l_commonString, f_END), sf('JcAllBinaryMediaManager', 'THIS'), fld(l_commonString, f_INIT)]))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_shutdown, [l_soundsFactoryInterface],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonString, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(l_logUtil, jm_putF, [fld(l_commonString, f_START), sf('JcAllBinaryMediaManager', 'THIS'), "shutdown"])),
        if(send(l_soundsFactoryInterface, jm_isInitialized, []), [
            do(send(new('JcSounds', [l_soundsFactoryInterface]), jm_stopAll, [])),
            local(l_soundInterfaceArray, send(l_soundsFactoryInterface, jm_getSoundInterfaceArray, [])),
            local(l_player, null),
            local(l_player2, null),
            local(l_androidMediaPlayerWrapper, null),
            for([local(l_i, 0)], cmp(lt, l_i, alen(l_soundInterfaceArray)), [do(pre(l_i, i, 1))], [
                if(ne(idx(l_soundInterfaceArray, l_i), null), [
                    set(l_player, send(idx(l_soundInterfaceArray, l_i), jm_getPlayerP, [])),
                    if(ne(l_player, null), [
                        set(l_player2, send(l_player, jm_getPlayerP, [])),
                        if(inst(l_player2, 'JcAndroidMediaPlayerWrapper'), [
                            set(l_androidMediaPlayerWrapper, l_player2),
                            do(send(scall('JcMediaPlayerUtil', jm_getInstance, []), jm_waitForMediaPlayer, [send(l_androidMediaPlayerWrapper, jm_getMediaPlayer, [])]))], [
                            throw(new('JcException', [cat(str("Unknown Property Player: "), str(send(send(l_player, jm_getClass, []), jm_getName, [])))]))])], [])], [])]),
            do(send(new('JcSounds', [l_soundsFactoryInterface]), jm_closeAll, [])),
            do(send(scall('JcTsUtil', jm_getInstance, []), jm_gc, [])),
            do(send(l_soundsFactoryInterface, jm_setInitialized, [false])),
            set(sf('JcAllBinaryMediaManager', 'mostUsedTotal'), 0)], []),
        do(send(l_logUtil, jm_putF, [fld(l_commonString, f_START), sf('JcAllBinaryMediaManager', 'THIS'), "shutdown"]))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_createPlayer, [l_resource],
    [nop,
        do(pre(sf('JcAllBinaryMediaManager', 'mostUsedTotal'), i, 1)),
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcGameFeatureFactory', jm_getInstance, []), f_SOUND)]), [
            try([
                ret(new('JcAndroidMediaPlayerWrapper', [l_resource]))], [c(['JcException'], l_e, [
                do(send(l_logUtil, jm_put, [cat(str(cat(str("Could not create AndroidMediaPlayerWrapper using NoPlayer at "), str(fld(scall('JcCommonLabels', jm_getInstance, []), f_TOTAL_LABEL)))), str(sf('JcAllBinaryMediaManager', 'mostUsedTotal'))), sf('JcAllBinaryMediaManager', 'THIS'), "createPlayer", l_e])),
                ret(sf('JcNoPlayer', 'NO_PLAYER'))])], none)], [
            ret(sf('JcNoPlayer', 'NO_PLAYER'))])]).

    
jmethod('JcAllBinaryMediaManager', s, jm_createPlayerFromInputStream, [l_stream, l_type],
    [nop,
        throw(new('JcMediaException', ["No Input Stream Player"]))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_playTone, [l_frequency, l_time, l_volume],
    [nop,
        throw(new('JcMediaException', ["No Tone Player"]))]).

    
jmethod('JcAllBinaryMediaManager', s, jm_isInitialized, [],
    [nop,
        ret(true)]).

