% Generated Code Do Not Modify

jclass('JcTimeDelayHelper', 'JObject', [], [f_startTime = 0, f_elapsedTimeAtPause = 0, f_delay = 0], [], 'org.allbinary.time', class).

jmethod('JcTimeDelayHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcTimeDelayHelper', s, jnew, [l_delay],
    [ret(alloc('JcTimeDelayHelper', jinit_JcTimeDelayHelper, [l_delay], false))]).

jmethod('JcTimeDelayHelper', i, jinit_JcTimeDelayHelper, [l_delay],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_startTime), conv(l, neg(i, 1))),
        set(fld(this, f_elapsedTimeAtPause), sf('JcLong', 'MIN_VALUE')),
        set(fld(this, f_delay), l_delay),
        do(send(this, jm_setStartTimeTNT, []))]).

    
jmethod('JcTimeDelayHelper', i, jm_isTimeTNT, [],
    [nop,
        local(l_currentTime, rt(currentTimeMillis, [])),
        if(cmp(gt, bin(l, sub, l_currentTime, fld(this, f_startTime)), conv(l, fld(this, f_delay))), [
            set(fld(this, f_startTime), l_currentTime),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcTimeDelayHelper', i, jm_isTimeSinceTNT, [l_delay],
    [nop,
        local(l_currentTime, rt(currentTimeMillis, [])),
        if(cmp(gt, bin(l, sub, l_currentTime, fld(this, f_startTime)), conv(l, l_delay)), [
            set(fld(this, f_startTime), l_currentTime),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcTimeDelayHelper', i, jm_isTime, [l_currentTime],
    [nop,
        if(cmp(gt, bin(l, sub, l_currentTime, fld(this, f_startTime)), conv(l, fld(this, f_delay))), [
            set(fld(this, f_startTime), l_currentTime),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcTimeDelayHelper', i, jm_isTimeWithoutReset, [l_currentTime],
    [nop,
        if(cmp(gt, bin(l, sub, l_currentTime, fld(this, f_startTime)), conv(l, fld(this, f_delay))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcTimeDelayHelper', i, jm_isTimeSince, [l_delay, l_currentTime],
    [nop,
        if(cmp(gt, bin(l, sub, l_currentTime, fld(this, f_startTime)), conv(l, fld(this, f_delay))), [
            set(fld(this, f_startTime), l_currentTime),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcTimeDelayHelper', i, jm_getElapsedTNT, [],
    [nop,
        ret(bin(l, sub, rt(currentTimeMillis, []), fld(this, f_startTime)))]).

    
jmethod('JcTimeDelayHelper', i, jm_getElapsed, [l_currentTime],
    [nop,
        ret(bin(l, sub, l_currentTime, fld(this, f_startTime)))]).

    
jmethod('JcTimeDelayHelper', i, jm_isElapsed, [l_currentTime, l_time],
    [nop,
        if(cmp(gt, send(this, jm_getElapsed, [l_currentTime]), l_time), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcTimeDelayHelper', i, jm_isElapsedTNT, [l_time],
    [nop,
        if(cmp(gt, send(this, jm_getElapsedTNT, []), l_time), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcTimeDelayHelper', i, jm_setStartTime, [l_startTime],
    [nop,
        set(fld(this, f_startTime), l_startTime)]).

    
jmethod('JcTimeDelayHelper', i, jm_getStartTime, [],
    [nop,
        ret(fld(this, f_startTime))]).

    
jmethod('JcTimeDelayHelper', i, jm_setStartTimeTNT, [],
    [nop,
        set(fld(this, f_startTime), rt(currentTimeMillis, []))]).

    
jmethod('JcTimeDelayHelper', i, jm_pause, [],
    [nop,
        set(fld(this, f_elapsedTimeAtPause), send(this, jm_getElapsedTNT, [])),
        set(fld(this, f_startTime), sf('JcLong', 'MAX_VALUE'))]).

    
jmethod('JcTimeDelayHelper', i, jm_resume, [],
    [nop,
        if(ne(fld(this, f_elapsedTimeAtPause), sf('JcLong', 'MIN_VALUE')), [
            set(fld(this, f_startTime), bin(l, add, rt(currentTimeMillis, []), fld(this, f_elapsedTimeAtPause))),
            set(fld(this, f_elapsedTimeAtPause), sf('JcLong', 'MIN_VALUE')),
            do(send(this, jm_setStartTimeTNT, [])),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcTimeDelayHelper', i, jm_toStringAt, [l_currentTime],
    [nop,
        local(l_elapsed, send(this, jm_getElapsed, [l_currentTime])),
        if(cmp(gt, l_elapsed, 0), [
            local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
            local(l_elapsedAsString, str(l_elapsed)),
            ret(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(l_commonLabels, f_START)]), jm_appendlong, [fld(this, f_startTime)]), jm_append, [fld(l_commonLabels, f_CURRENT)]), jm_appendlong, [l_currentTime]), jm_append, [fld(l_commonLabels, f_ELAPSED)]), jm_append, [l_elapsedAsString]), jm_toString, []))], [
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])]).

    
jmethod('JcTimeDelayHelper', i, jm_toString, [],
    [nop,
        local(l_currentTime, rt(currentTimeMillis, [])),
        local(l_elapsed, send(this, jm_getElapsed, [l_currentTime])),
        if(cmp(gt, l_elapsed, 0), [
            local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
            local(l_elapsedAsString, str(l_elapsed)),
            ret(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(l_commonLabels, f_START)]), jm_appendlong, [fld(this, f_startTime)]), jm_append, [fld(l_commonLabels, f_CURRENT)]), jm_appendlong, [l_currentTime]), jm_append, [fld(l_commonLabels, f_ELAPSED)]), jm_append, [l_elapsedAsString]), jm_toString, []))], [
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))])]).

