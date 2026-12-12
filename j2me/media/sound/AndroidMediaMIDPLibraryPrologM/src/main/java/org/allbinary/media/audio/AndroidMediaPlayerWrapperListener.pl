% Generated Code Do Not Modify

jclass('JcAndroidMediaPlayerWrapperListener', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_androidMediaPlayerWrapper = null, f_mOnBufferingUpdateListener = null, f_mOnPreparedListener = null, f_mOnErrorListener = null, f_mOnCompletionListener = null], [], 'org.allbinary.media.audio', class).

jclass('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', 'JObject', ['JcMediaPlayer_OnBufferingUpdateListener'], [], [], 'org.allbinary.media.audio', class).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', s, jclinit, [],
    [nop]).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', s, jnew, [],
    [ret(alloc('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener, [], true))]).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', i, jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', i, jm_onBufferingUpdate, [l_mediaPlayer, l_i],
    [nop]).

jclass('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', 'JObject', ['JcMediaPlayer_OnPreparedListener'], [], [], 'org.allbinary.media.audio', class).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', s, jclinit, [],
    [nop]).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', s, jnew, [],
    [ret(alloc('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener, [], true))]).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', i, jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', i, jm_onPrepared, [l_mp],
    [nop]).

jclass('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', 'JObject', ['JcMediaPlayer_OnErrorListener'], [], [], 'org.allbinary.media.audio', class).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', s, jclinit, [],
    [nop]).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', s, jnew, [],
    [ret(alloc('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener, [], true))]).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', i, jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', i, jm_onError, [l_mp, l_what, l_extra],
    [nop,
            ret(false)]).

jclass('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', 'JObject', ['JcMediaPlayer_OnCompletionListener'], [], [], 'org.allbinary.media.audio', class).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', s, jclinit, [],
    [nop]).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', s, jnew, [],
    [ret(alloc('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener, [], true))]).

jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', i, jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', i, jm_onCompletion, [l_mp],
    [nop]).

jclass('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener', 'JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', [], [f_ON_BUFFERING_UPDATE = null, f_androidMediaPlayerWrapperListener = null], [], 'org.allbinary.media.audio', class).

jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener', s, jclinit, [],
    [nop,
        do(scall('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', jclinit, []))]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener', s, jnew, [l_androidMediaPlayerWrapperListener],
    [ret(alloc('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener', jinit_JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener, [l_androidMediaPlayerWrapperListener], true))]).

jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener', i, jinit_JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener, [l_androidMediaPlayerWrapperListener],
    [nop,
        do(nv(this, 'JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener', jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener, [])),
        set(fld(this, f_ON_BUFFERING_UPDATE), "onBufferingUpdate()"),
            set(fld(this, f_androidMediaPlayerWrapperListener), l_androidMediaPlayerWrapperListener)]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener', i, jm_onBufferingUpdate, [l_mediaPlayer, l_i],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            do(send(l_logUtil, jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, ["Update buffer: "]), jm_appendint, [l_i]), jm_append, ["%"]), jm_toString, []), this, fld(this, f_ON_BUFFERING_UPDATE)])),
            do(send(fld(fld(this, f_androidMediaPlayerWrapperListener), f_androidMediaPlayerWrapper), jm_update, [sf('JcPlayerListener', 'DEVICE_UNAVAILABLE')]))]).

jclass('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener', 'JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', [], [f_ON_PREPARE = null, f_androidMediaPlayerWrapperListener = null], [], 'org.allbinary.media.audio', class).

jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener', s, jclinit, [],
    [nop,
        do(scall('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', jclinit, []))]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener', s, jnew, [l_androidMediaPlayerWrapperListener],
    [ret(alloc('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener', jinit_JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener, [l_androidMediaPlayerWrapperListener], true))]).

jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener', i, jinit_JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener, [l_androidMediaPlayerWrapperListener],
    [nop,
        do(nv(this, 'JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener', jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener, [])),
        set(fld(this, f_ON_PREPARE), "onPrepare()"),
            set(fld(this, f_androidMediaPlayerWrapperListener), l_androidMediaPlayerWrapperListener)]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener', i, jm_onPrepared, [l_mp],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), this, fld(this, f_ON_PREPARE)])),
            do(send(fld(fld(this, f_androidMediaPlayerWrapperListener), f_androidMediaPlayerWrapper), jm_update, [sf('JcPlayerListener', 'DEVICE_AVAILABLE')]))]).

jclass('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener', 'JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', [], [f_ON_ERROR = null, f_androidMediaPlayerWrapperListener = null], [], 'org.allbinary.media.audio', class).

jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener', s, jclinit, [],
    [nop,
        do(scall('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', jclinit, []))]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener', s, jnew, [l_androidMediaPlayerWrapperListener],
    [ret(alloc('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener', jinit_JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener, [l_androidMediaPlayerWrapperListener], true))]).

jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener', i, jinit_JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener, [l_androidMediaPlayerWrapperListener],
    [nop,
        do(nv(this, 'JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener', jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener, [])),
        set(fld(this, f_ON_ERROR), "onError()"),
            set(fld(this, f_androidMediaPlayerWrapperListener), l_androidMediaPlayerWrapperListener)]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener', i, jm_onError, [l_mp, l_what, l_extra],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            do(send(l_logUtil, jm_putF, [send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_append, ["What: "]), jm_appendint, [l_what]), jm_append, [" Extra: "]), jm_appendint, [l_extra]), jm_toString, []), this, fld(this, f_ON_ERROR)])),
            do(send(fld(fld(this, f_androidMediaPlayerWrapperListener), f_androidMediaPlayerWrapper), jm_update, [sf('JcPlayerListener', 'ERROR')])),
            ret(true)]).

jclass('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener', 'JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', [], [f_ON_COMPLETE = null, f_androidMediaPlayerWrapperListener = null], [], 'org.allbinary.media.audio', class).

jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener', s, jclinit, [],
    [nop,
        do(scall('JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', jclinit, []))]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener', s, jnew, [l_androidMediaPlayerWrapperListener],
    [ret(alloc('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener', jinit_JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener, [l_androidMediaPlayerWrapperListener], true))]).

jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener', i, jinit_JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener, [l_androidMediaPlayerWrapperListener],
    [nop,
        do(nv(this, 'JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener', jinit_JcAndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener, [])),
        set(fld(this, f_ON_COMPLETE), "onComplete()"),
            set(fld(this, f_androidMediaPlayerWrapperListener), l_androidMediaPlayerWrapperListener)]).

        
jmethod('JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener', i, jm_onCompletion, [l_mp],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_putF, [fld(l_commonStrings, f_START), this, fld(this, f_ON_COMPLETE)])),
            do(send(fld(fld(this, f_androidMediaPlayerWrapperListener), f_androidMediaPlayerWrapper), jm_update, [sf('JcPlayerListener', 'END_OF_MEDIA')]))]).

jmethod('JcAndroidMediaPlayerWrapperListener', s, jclinit, [],
    [nop]).

    
jmethod('JcAndroidMediaPlayerWrapperListener', s, jnew, [l_androidMediaPlayerWrapper],
    [ret(alloc('JcAndroidMediaPlayerWrapperListener', jinit_JcAndroidMediaPlayerWrapperListener, [l_androidMediaPlayerWrapper], false))]).

jmethod('JcAndroidMediaPlayerWrapperListener', i, jinit_JcAndroidMediaPlayerWrapperListener, [l_androidMediaPlayerWrapper],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_androidMediaPlayerWrapper), sf('JcAndroidMediaPlayerWrapper', 'NULL_ANDROID_MEDIA_PLAYER_WRAPPER')),
        set(fld(this, f_mOnBufferingUpdateListener), newouter(this, 'JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener', [this])),
        set(fld(this, f_mOnPreparedListener), newouter(this, 'JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener', [this])),
        set(fld(this, f_mOnErrorListener), newouter(this, 'JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener', [this])),
        set(fld(this, f_mOnCompletionListener), newouter(this, 'JcAndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener', [this])),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            set(fld(this, f_androidMediaPlayerWrapper), l_androidMediaPlayerWrapper),
            local(l_mediaPlayer, send(l_androidMediaPlayerWrapper, jm_getMediaPlayer, [])),
            do(send(l_mediaPlayer, jm_setOnCompletionListener, [fld(this, f_mOnCompletionListener)])),
            do(send(l_mediaPlayer, jm_setOnBufferingUpdateListener, [fld(this, f_mOnBufferingUpdateListener)])),
            do(send(l_mediaPlayer, jm_setOnPreparedListener, [fld(this, f_mOnPreparedListener)])),
            do(send(l_mediaPlayer, jm_setOnErrorListener, [fld(this, f_mOnErrorListener)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))])], none)]).

