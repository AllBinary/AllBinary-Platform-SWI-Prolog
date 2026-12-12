% Generated Code Do Not Modify

jclass('JcHudTimer', 'JObject', [], [f_startTime = 0, f_hundredthTime = 0, f_maxTime = 0, f_modifier = 0, f_hundrethsString = null, f_totalDigits = 0, f_primitiveLongUtil = null, f_MAX = null, f_gameTickTimeDelayHelper = null], [], 'org.allbinary.game.ag.layer.hud.basic.time', class).

jmethod('JcHudTimer', s, jclinit, [],
    [nop]).

    
jmethod('JcHudTimer', s, jnew, [l_maxTime],
    [ret(alloc('JcHudTimer', jinit_JcHudTimer, [l_maxTime], false))]).

jmethod('JcHudTimer', i, jinit_JcHudTimer, [l_maxTime],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_startTime), conv(l, neg(i, 1))),
        set(fld(this, f_hundrethsString), fld(scall('JcPrimitiveLongSingleton', jm_getInstance, []), f_ZERO)),
        set(fld(this, f_totalDigits), 1),
        set(fld(this, f_MAX), arr([76, 79, 76])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_primitiveLongUtil), scall('JcPrimitiveLongUtil', jm_createPowerOfTen, [l_maxTime])),
        set(fld(this, f_maxTime), conv(l, l_maxTime))]).

    
jmethod('JcHudTimer', i, jm_start, [],
    [nop,
        set(fld(this, f_hundredthTime), 0),
        set(fld(this, f_startTime), fld(fld(this, f_gameTickTimeDelayHelper), f_startTime))]).

    
jmethod('JcHudTimer', i, jm_get, [],
    [nop,
        ret(fld(this, f_hundredthTime))]).

    
jmethod('JcHudTimer', i, jm_update, [],
    [nop,
        local(l_lastLowerTime, fld(this, f_hundredthTime)),
        local(l_currentTime, bin(l, sub, bin(l, add, fld(this, f_modifier), fld(fld(this, f_gameTickTimeDelayHelper), f_startTime)), fld(this, f_startTime))),
        if(cmp(lt, l_currentTime, 0), [
            set(l_currentTime, 0)], []),
        set(fld(this, f_hundredthTime), bin(l, div, l_currentTime, 100)),
        if(cmp(ge, fld(this, f_hundredthTime), fld(this, f_maxTime)), [
            if(cmp(gt, fld(this, f_startTime), 0), [
                set(fld(this, f_hundrethsString), fld(this, f_MAX))], [])], [
            if(ne(l_lastLowerTime, fld(this, f_hundredthTime)), [
            set(fld(this, f_hundrethsString), send(fld(this, f_primitiveLongUtil), jm_getCharArray, [conv(i, fld(this, f_hundredthTime))])),
            set(fld(this, f_totalDigits), send(fld(this, f_primitiveLongUtil), jm_getCurrentTotalDigits, []))], [])])]).

    
jmethod('JcHudTimer', i, jm_reduce, [l_value],
    [nop,
        set(fld(this, f_modifier), bin(l, sub, fld(this, f_modifier), conv(l, l_value)))]).

    
jmethod('JcHudTimer', i, jm_add, [l_value],
    [nop,
        set(fld(this, f_modifier), bin(l, add, fld(this, f_modifier), conv(l, l_value)))]).

    
jmethod('JcHudTimer', i, jm_getTimeChars, [],
    [nop,
        ret(fld(this, f_hundrethsString))]).

    
jmethod('JcHudTimer', i, jm_getCurrentTotalDigits, [],
    [nop,
        ret(fld(this, f_totalDigits))]).

