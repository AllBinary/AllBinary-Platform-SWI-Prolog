% Generated Code Do Not Modify

jclass('JcPlayerComposite', 'JObject', ['JcControllable', 'JcPlayer'], [f_logUtil = null, f_commonStrings = null, f_player = null, f_timeElapsedHelper = null, f_gameTickTimeDelayHelper = null], [], 'org.allbinary.media.audio', class).

jmethod('JcPlayerComposite', s, jclinit, [],
    [nop]).

    
jmethod('JcPlayerComposite', s, jnew, [l_player, l_repeatTime],
    [ret(alloc('JcPlayerComposite', jinit_JcPlayerComposite, [l_player, l_repeatTime], false))]).

jmethod('JcPlayerComposite', i, jinit_JcPlayerComposite, [l_player, l_repeatTime],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_timeElapsedHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_player), l_player),
        set(fld(fld(this, f_timeElapsedHelper), f_delay), l_repeatTime)]).

    
jmethod('JcPlayerComposite', i, jm_addPlayerListener, [l_playerListener],
    [nop,
        do(send(fld(this, f_player), jm_addPlayerListener, [l_playerListener]))]).

    
jmethod('JcPlayerComposite', i, jm_removePlayerListener, [l_playerListener],
    [nop,
        do(send(fld(this, f_player), jm_removePlayerListener, [l_playerListener]))]).

    
jmethod('JcPlayerComposite', i, jm_close, [],
    [nop,
        do(send(fld(this, f_player), jm_close, []))]).

    
jmethod('JcPlayerComposite', i, jm_deallocate, [],
    [nop,
        do(send(fld(this, f_player), jm_deallocate, []))]).

    
jmethod('JcPlayerComposite', i, jm_getContentType, [],
    [nop,
        ret(send(fld(this, f_player), jm_getContentType, []))]).

    
jmethod('JcPlayerComposite', i, jm_getDuration, [],
    [nop,
        ret(send(fld(this, f_player), jm_getDuration, []))]).

    
jmethod('JcPlayerComposite', i, jm_getMediaTime, [],
    [nop,
        ret(send(fld(this, f_player), jm_getMediaTime, []))]).

    
jmethod('JcPlayerComposite', i, jm_getTimeBase, [],
    [nop,
        ret(send(fld(this, f_player), jm_getTimeBase, []))]).

    
jmethod('JcPlayerComposite', i, jm_setTimeBase, [l_timeBase],
    [nop,
        do(send(fld(this, f_player), jm_setTimeBase, [l_timeBase]))]).

    
jmethod('JcPlayerComposite', i, jm_prefetch, [],
    [nop,
        try([
            do(send(fld(this, f_player), jm_prefetch, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "prefetch", l_e]))])], none)]).

    
jmethod('JcPlayerComposite', i, jm_realize, [],
    [nop,
        try([
            do(send(fld(this, f_player), jm_realize, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "realize", l_e]))])], none)]).

    
jmethod('JcPlayerComposite', i, jm_getState, [],
    [nop,
        ret(send(fld(this, f_player), jm_getState, []))]).

    
jmethod('JcPlayerComposite', i, jm_setLoopCount, [l_count],
    [nop,
        do(send(fld(this, f_player), jm_setLoopCount, [l_count]))]).

    
jmethod('JcPlayerComposite', i, jm_setMediaTime, [l_now],
    [nop,
        try([
            ret(send(fld(this, f_player), jm_setMediaTime, [l_now]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setMediaTime", l_e])),
            ret(conv(l, neg(i, 1)))])], none)]).

    
jmethod('JcPlayerComposite', i, jm_start, [],
    [nop,
        try([
            if(send(fld(this, f_timeElapsedHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)]), [
                do(send(fld(this, f_player), jm_start, []))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_START_METHOD_NAME), l_e]))])], none)]).

    
jmethod('JcPlayerComposite', i, jm_stop, [],
    [nop,
        try([
            do(send(fld(this, f_player), jm_stop, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "stop", l_e]))])], none)]).

    
jmethod('JcPlayerComposite', i, jm_getControl, [l_controlType],
    [nop,
        ret(send(fld(this, f_player), jm_getControl, [l_controlType]))]).

    
jmethod('JcPlayerComposite', i, jm_getControls, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPlayerComposite', i, jm_setVolume, [l_leftVolume, l_rightVolume],
    [nop,
        local(l_controllable2, fld(this, f_player)),
        do(send(l_controllable2, jm_setVolume, [l_leftVolume, l_rightVolume]))]).

    
jmethod('JcPlayerComposite', i, jm_getPlayerP, [],
    [nop,
        ret(fld(this, f_player))]).

