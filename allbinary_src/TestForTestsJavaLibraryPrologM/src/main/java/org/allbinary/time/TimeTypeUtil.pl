% Generated Code Do Not Modify

jclass('JcTimeTypeUtil', 'JObject', [], [f_NIGHT = null, f_DAY = null], ['instance' = null], 'org.allbinary.time', class).

jmethod('JcTimeTypeUtil', s, jclinit, [],
    [nop,
        set(sf('JcTimeTypeUtil', 'instance'), new('JcTimeTypeUtil', []))]).

jmethod('JcTimeTypeUtil', s, jnew, [],
    [ret(alloc('JcTimeTypeUtil', jinit_JcTimeTypeUtil, [], false))]).

jmethod('JcTimeTypeUtil', i, jinit_JcTimeTypeUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NIGHT), "Night"),
        set(fld(this, f_DAY), "Day")]).

    
jmethod('JcTimeTypeUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTimeTypeUtil', 'instance'))]).

    
jmethod('JcTimeTypeUtil', i, jm_isNight, [],
    [nop,
        local(l_hoursOfDay, send(this, jm_getHourOfDay, [])),
        ret(or(cmp(lt, l_hoursOfDay, 6), cmp(gt, l_hoursOfDay, 18)))]).

    
jmethod('JcTimeTypeUtil', i, jm_getHourOfDay, [],
    [nop,
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        ret(send(l_calendar, jm_get, [sf('JcCalendar', 'HOUR_OF_DAY')]))]).

    
jmethod('JcTimeTypeUtil', i, jm_getNightOrDay, [],
    [nop,
        ret(cond(send(this, jm_isNight, []), fld(this, f_NIGHT), fld(this, f_DAY)))]).

    
jmethod('JcTimeTypeUtil', i, jm_getHourOfDay, [l_timeInMillis],
    [nop,
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        do(send(l_calendar, jm_setTimeInMillis, [l_timeInMillis])),
        ret(send(l_calendar, jm_get, [sf('JcCalendar', 'HOUR_OF_DAY')]))]).

    
jmethod('JcTimeTypeUtil', i, jm_isNight, [l_timeInMillis],
    [nop,
        local(l_hoursOfDay, send(this, jm_getHourOfDay, [l_timeInMillis])),
        ret(or(cmp(lt, l_hoursOfDay, 6), cmp(gt, l_hoursOfDay, 18)))]).

    
jmethod('JcTimeTypeUtil', i, jm_getNightOrDay, [l_timeInMillis],
    [nop,
        ret(cond(send(this, jm_isNight, [l_timeInMillis]), fld(this, f_NIGHT), fld(this, f_DAY)))]).

