% Generated Code Do Not Modify

jclass('JcBaseGameStatistics', 'JObject', [], [f_timeDelayHelper = null, f_updateDelayHelper = null, f_totalRefreshes = 0, f_totalFrames = 0, f_gameTickTimeDelayHelper = null, f_DEFAULT_SCALE_FACTOR = 0, f_NOT = null, f_EMPTY_STRING = null, f_STRING_ARRAY = null, f_SPACE_CHAR = 0, f_PLUS_CHAR = 0, f_X_CHAR = 0, f_CHAR_ARRAY = null, f_primitiveLongSingleton = null], [], 'org.allbinary.canvas', class).

jmethod('JcBaseGameStatistics', s, jclinit, [],
    [nop]).

    
jmethod('JcBaseGameStatistics', s, jnew, [],
    [ret(alloc('JcBaseGameStatistics', jinit_JcBaseGameStatistics, [], false))]).

jmethod('JcBaseGameStatistics', i, jinit_JcBaseGameStatistics, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [sf('JcInteger', 'MAX_VALUE')])),
        set(fld(this, f_updateDelayHelper), new('JcTimeDelayHelper', [2000])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_DEFAULT_SCALE_FACTOR), fld(scall('JcScaleFactorFactory', jm_getInstance, []), f_DEFAULT_SCALE_FACTOR)),
        set(fld(this, f_NOT), "Not enough Time to Calculate"),
        set(fld(this, f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_STRING_ARRAY), arr([" Total Time: ", fld(this, f_EMPTY_STRING), " Total Frames: ", fld(this, f_EMPTY_STRING), " Frames/10 Sec: ", fld(this, f_EMPTY_STRING), " Total Paints: ", fld(this, f_EMPTY_STRING), " Paints/10 Sec: ", fld(this, f_EMPTY_STRING)])),
        set(fld(this, f_SPACE_CHAR), 32),
        set(fld(this, f_PLUS_CHAR), 43),
        set(fld(this, f_X_CHAR), 88),
        set(fld(this, f_CHAR_ARRAY), arr([arr([70, 114, 97, 109, 101, 115, 47, 49, 48, 32, 83, 101, 99, 58]), arr([88, 88]), arr([80, 97, 105, 110, 116, 115, 47, 49, 48, 32, 83, 101, 99, 58]), arr([88, 88])])),
        set(fld(this, f_primitiveLongSingleton), scall('JcPrimitiveLongSingleton', jm_getInstance, []))]).

    
jmethod('JcBaseGameStatistics', i, jm_init, [],
    [nop,
        do(send(fld(this, f_timeDelayHelper), jm_setStartTimeTNT, [])),
        set(fld(this, f_totalRefreshes), 0),
        set(fld(this, f_totalFrames), 0)]).

    
jmethod('JcBaseGameStatistics', i, jm_add, [l_string],
    [nop]).

    
jmethod('JcBaseGameStatistics', i, jm_process, [],
    [nop]).

    
jmethod('JcBaseGameStatistics', i, jm_nextFrame, [],
    [nop,
        do(pre(fld(this, f_totalFrames), l, 1))]).

    
jmethod('JcBaseGameStatistics', i, jm_nextRefresh, [],
    [nop,
        do(pre(fld(this, f_totalRefreshes), l, 1))]).

    
jmethod('JcBaseGameStatistics', i, jm_getRefreshRate, [],
    [nop,
        local(l_elapsed, send(fld(this, f_timeDelayHelper), jm_getElapsed, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)])),
        if(cmp(gt, l_elapsed, 1), [
            local(l_time, conv(s, bin(l, div, fld(this, f_totalRefreshes), bin(l, shr, l_elapsed, fld(this, f_DEFAULT_SCALE_FACTOR))))),
            ret(l_time)], [
            ret(0)])]).

    
jmethod('JcBaseGameStatistics', i, jm_getTimeDelayHelper, [],
    [nop,
        ret(fld(this, f_timeDelayHelper))]).

    
jmethod('JcBaseGameStatistics', i, jm_to2DCharArray, [],
    [nop,
        local(l_totalTime, send(fld(this, f_timeDelayHelper), jm_getElapsed, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)])),
        set(l_totalTime, bin(l, shr, l_totalTime, fld(this, f_DEFAULT_SCALE_FACTOR))),
        if(and(cmp(gt, l_totalTime, 0), send(fld(this, f_updateDelayHelper), jm_isTime, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)])), [
            local(l_framesPerSec, conv(i, bin(l, div, fld(this, f_totalFrames), l_totalTime))),
            if(cmp(lt, l_framesPerSec, 10), [
                set(idx(idx(fld(this, f_CHAR_ARRAY), 1), 0), fld(this, f_SPACE_CHAR)),
                set(idx(idx(fld(this, f_CHAR_ARRAY), 1), 1), idx(fld(fld(this, f_primitiveLongSingleton), f_NUMBER_CHAR_ARRAY), l_framesPerSec))], [
                if(cmp(lt, l_framesPerSec, 100), [
                local(l_tens, bin(i, div, l_framesPerSec, 10)),
                local(l_removeTens, bin(i, mul, l_tens, 10)),
                set(idx(idx(fld(this, f_CHAR_ARRAY), 1), 0), idx(fld(fld(this, f_primitiveLongSingleton), f_NUMBER_CHAR_ARRAY), l_tens)),
                set(idx(idx(fld(this, f_CHAR_ARRAY), 1), 1), idx(fld(fld(this, f_primitiveLongSingleton), f_NUMBER_CHAR_ARRAY), bin(i, sub, l_framesPerSec, l_removeTens)))], [
                set(idx(idx(fld(this, f_CHAR_ARRAY), 1), 0), fld(this, f_PLUS_CHAR)),
                set(idx(idx(fld(this, f_CHAR_ARRAY), 1), 1), fld(this, f_PLUS_CHAR))])]),
            local(l_refreshesPerSec, conv(i, bin(l, div, fld(this, f_totalRefreshes), l_totalTime))),
            if(cmp(lt, l_refreshesPerSec, 10), [
                set(idx(idx(fld(this, f_CHAR_ARRAY), 3), 0), fld(this, f_X_CHAR)),
                set(idx(idx(fld(this, f_CHAR_ARRAY), 3), 1), idx(fld(fld(this, f_primitiveLongSingleton), f_NUMBER_CHAR_ARRAY), l_refreshesPerSec))], [
                if(cmp(lt, l_refreshesPerSec, 100), [
                local(l_tens, bin(i, div, l_refreshesPerSec, 10)),
                local(l_removeTens, bin(i, mul, l_tens, 10)),
                set(idx(idx(fld(this, f_CHAR_ARRAY), 3), 0), idx(fld(fld(this, f_primitiveLongSingleton), f_NUMBER_CHAR_ARRAY), bin(i, div, l_refreshesPerSec, 10))),
                set(idx(idx(fld(this, f_CHAR_ARRAY), 3), 1), idx(fld(fld(this, f_primitiveLongSingleton), f_NUMBER_CHAR_ARRAY), bin(i, sub, l_refreshesPerSec, l_removeTens)))], [
                set(idx(idx(fld(this, f_CHAR_ARRAY), 3), 0), fld(this, f_PLUS_CHAR)),
                set(idx(idx(fld(this, f_CHAR_ARRAY), 3), 1), fld(this, f_PLUS_CHAR))])])], []),
        ret(fld(this, f_CHAR_ARRAY))]).

    
jmethod('JcBaseGameStatistics', i, jm_toStringArray, [],
    [nop,
        local(l_totalTime, send(fld(this, f_timeDelayHelper), jm_getElapsed, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)])),
        set(l_totalTime, bin(l, div, l_totalTime, 10000)),
        if(cmp(gt, l_totalTime, 0), [
            set(idx(fld(this, f_STRING_ARRAY), 1), str(l_totalTime)),
            set(idx(fld(this, f_STRING_ARRAY), 3), str(fld(this, f_totalFrames))),
            set(idx(fld(this, f_STRING_ARRAY), 5), str(bin(l, div, fld(this, f_totalFrames), l_totalTime))),
            set(idx(fld(this, f_STRING_ARRAY), 7), str(fld(this, f_totalRefreshes))),
            set(idx(fld(this, f_STRING_ARRAY), 9), str(bin(l, div, fld(this, f_totalRefreshes), l_totalTime)))], [
            local(l_string, fld(this, f_EMPTY_STRING)),
            set(idx(fld(this, f_STRING_ARRAY), 1), l_string),
            set(idx(fld(this, f_STRING_ARRAY), 3), l_string),
            set(idx(fld(this, f_STRING_ARRAY), 5), l_string),
            set(idx(fld(this, f_STRING_ARRAY), 7), l_string),
            set(idx(fld(this, f_STRING_ARRAY), 9), l_string)]),
        ret(fld(this, f_STRING_ARRAY))]).

    
jmethod('JcBaseGameStatistics', i, jm_toStringAt, [l_totalTime],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [idx(fld(this, f_STRING_ARRAY), 0)])),
        do(send(l_stringBuffer, jm_appendlong, [l_totalTime])),
        do(send(l_stringBuffer, jm_append, [idx(fld(this, f_STRING_ARRAY), 2)])),
        do(send(l_stringBuffer, jm_appendlong, [fld(this, f_totalFrames)])),
        do(send(l_stringBuffer, jm_append, [idx(fld(this, f_STRING_ARRAY), 4)])),
        do(send(l_stringBuffer, jm_appendlong, [bin(l, div, fld(this, f_totalFrames), l_totalTime)])),
        if(cmp(gt, fld(this, f_totalRefreshes), 0), [
            do(send(l_stringBuffer, jm_append, [idx(fld(this, f_STRING_ARRAY), 6)])),
            do(send(l_stringBuffer, jm_appendlong, [fld(this, f_totalRefreshes)])),
            do(send(l_stringBuffer, jm_append, [idx(fld(this, f_STRING_ARRAY), 8)])),
            do(send(l_stringBuffer, jm_appendlong, [bin(l, div, fld(this, f_totalRefreshes), l_totalTime)])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcBaseGameStatistics', i, jm_toString, [],
    [nop,
        local(l_totalTime, send(fld(this, f_timeDelayHelper), jm_getElapsed, [fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)])),
        set(l_totalTime, bin(l, div, l_totalTime, 1000)),
        if(cmp(gt, l_totalTime, 0), [
            ret(send(this, jm_toStringAt, [l_totalTime]))], [
            ret(fld(this, f_NOT))])]).

