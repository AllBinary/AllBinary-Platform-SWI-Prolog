% Generated Code Do Not Modify

jclass('JcAndroidMediaPlayerWrapper', 'JcBasicPlayer', [], [f_logUtil = null, f_mediaPlayer = null], ['NULL_ANDROID_MEDIA_PLAYER_WRAPPER' = null], 'org.allbinary.media.audio', class).

jmethod('JcAndroidMediaPlayerWrapper', s, jclinit, [],
    [nop,
        do(scall('JcBasicPlayer', jclinit, [])),
        set(sf('JcAndroidMediaPlayerWrapper', 'NULL_ANDROID_MEDIA_PLAYER_WRAPPER'), scall('JcAndroidMediaPlayerWrapper', jm_createPlayerWrapper, []))]).

    
jmethod('JcAndroidMediaPlayerWrapper', s, jm_createPlayerWrapper, [],
    [nop,
        try([
            ret(new('JcAndroidMediaPlayerWrapper', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))], [c(['JcException'], l_e, [
            throw(new('JcRuntimeException', []))])], none)]).

    
jmethod('JcAndroidMediaPlayerWrapper', s, jnew, [l_resource],
    [ret(alloc('JcAndroidMediaPlayerWrapper', jinit_JcAndroidMediaPlayerWrapper, [l_resource], false))]).

jmethod('JcAndroidMediaPlayerWrapper', i, jinit_JcAndroidMediaPlayerWrapper, [l_resource],
    [nop,
        do(nv(this, 'JcBasicPlayer', jinit_JcBasicPlayer, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_mediaPlayer), sf('JcNullAndroidCanvas', 'NULL_MEDIA_PLAYER')),
        try([
            if(eq(l_resource, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)), [], [
                local(l_resourceUtil, scall('JcResourceUtil', jm_getInstance, [])),
                local(l_mediaPlayer, scall('JcMediaPlayer', jm_create, [send(l_resourceUtil, jm_getContext, []), send(send(l_resourceUtil, jm_getResourceId, [l_resource]), jm_intValue, [])])),
                if(eq(l_mediaPlayer, null), [
                    throw(new('JcException', [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Failed to create media player for: "]), jm_append, [l_resource]), jm_append, [" with id: "]), jm_append, [send(send(l_resourceUtil, jm_getResourceId, [l_resource]), jm_toString, [])]), jm_toString, [])]))], []),
                do(send(this, jm_setMediaPlayer, [l_mediaPlayer])),
                do(send(fld(this, f_mediaPlayer), jm_setLooping, [false]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [cat(str(fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)), str(l_resource)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e])),
            throw(l_e)])], none)]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_setLoopCount, [l_count],
    [nop,
        do(sup(this, 'JcBasicPlayer', jm_setLoopCount, [l_count])),
        if(and(ne(fld(this, f_mediaPlayer), sf('JcNullAndroidCanvas', 'NULL_MEDIA_PLAYER')), ne(fld(this, f_mediaPlayer), null)), [
            if(eq(l_count, 0), [
                do(send(fld(this, f_mediaPlayer), jm_setLooping, [false]))], [])], [])]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_addPlayerListener, [l_playerListener],
    [nop,
        do(sup(this, 'JcBasicPlayer', jm_addPlayerListener, [l_playerListener]))]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_removePlayerListener, [l_playerListener],
    [nop,
        do(sup(this, 'JcBasicPlayer', jm_removePlayerListener, [l_playerListener]))]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_getState, [],
    [nop,
        if(send(fld(this, f_mediaPlayer), jm_isPlaying, []), [
            ret(sf('JcPlayer', 'STARTED'))], [
            ret(sf('JcPlayer', 'PREFETCHED'))])]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_close, [],
    [nop,
        try([
            do(send(fld(this, f_mediaPlayer), jm_release, [])),
            set(fld(this, f_mediaPlayer), sf('JcNullAndroidCanvas', 'NULL_MEDIA_PLAYER'))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CLOSE), l_e]))])], none)]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_start, [],
    [nop,
        try([
            if(send(fld(this, f_mediaPlayer), jm_isPlaying, []), [
                do(send(fld(this, f_mediaPlayer), jm_pause, [])),
                do(send(fld(this, f_mediaPlayer), jm_seekTo, [0]))], []),
            do(send(fld(this, f_mediaPlayer), jm_start, [])),
            do(sup(this, 'JcBasicPlayer', jm_start, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_START_METHOD_NAME), l_e]))])], none)]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_stop, [],
    [nop,
        try([
            do(send(fld(this, f_mediaPlayer), jm_stop, [])),
            do(send(fld(this, f_mediaPlayer), jm_prepare, [])),
            do(sup(this, 'JcBasicPlayer', jm_stop, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "stop", l_e]))])], none)]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_update, [l_event],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("LineEvent: "), str(l_event)), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
        local(l_size, send(fld(this, f_listenersList), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_listener, idx(fld(fld(this, f_listenersList), f_objectArray), l_index)),
            do(send(l_listener, jm_playerUpdate, [this, l_event, fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)]))])]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_setVolume, [l_leftVolume, l_rightVolume],
    [nop,
        do(send(fld(this, f_mediaPlayer), jm_setVolume, [bin(d, div, conv(d, l_leftVolume), 100.0), bin(d, div, conv(d, l_rightVolume), 100.0)]))]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_getDuration, [],
    [nop,
        ret(conv(l, send(fld(this, f_mediaPlayer), jm_getDuration, [])))]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_setMediaPlayer, [l_mediaPlayer],
    [nop,
        set(fld(this, f_mediaPlayer), l_mediaPlayer)]).

    
jmethod('JcAndroidMediaPlayerWrapper', i, jm_getMediaPlayer, [],
    [nop,
        ret(fld(this, f_mediaPlayer))]).

