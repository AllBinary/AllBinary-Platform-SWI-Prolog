% Generated Code Do Not Modify

jclass('JcGameTickTimeDelayHelper', 'JObject', [], [f_timeDelta = 0, f_startTime = 0, f_lastStartTime = 0], [], 'org.allbinary.time', class).

jmethod('JcGameTickTimeDelayHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcGameTickTimeDelayHelper', s, jnew, [l_startTime],
    [ret(alloc('JcGameTickTimeDelayHelper', jinit_JcGameTickTimeDelayHelper, [l_startTime], false))]).

jmethod('JcGameTickTimeDelayHelper', i, jinit_JcGameTickTimeDelayHelper, [l_startTime],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_startTime), l_startTime),
        set(fld(this, f_lastStartTime), 0)]).

    
jmethod('JcGameTickTimeDelayHelper', i, jm_setStartTime, [],
    [nop,
        set(fld(this, f_startTime), rt(currentTimeMillis, [])),
        ret(fld(this, f_startTime))]).

    
jmethod('JcGameTickTimeDelayHelper', i, jm_loop, [],
    [nop,
        if(eq(fld(this, f_lastStartTime), sf('JcLong', 'MIN_VALUE')), [
            set(fld(this, f_timeDelta), 0)], [
            set(fld(this, f_timeDelta), bin(l, sub, rt(currentTimeMillis, []), fld(this, f_lastStartTime)))])]).

    
jmethod('JcGameTickTimeDelayHelper', i, jm_getTimeFromStart, [],
    [nop,
        ret(bin(l, sub, fld(this, f_startTime), fld(this, f_lastStartTime)))]).

