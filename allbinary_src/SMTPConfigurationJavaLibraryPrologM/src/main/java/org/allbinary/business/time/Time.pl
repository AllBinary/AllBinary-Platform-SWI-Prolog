% Generated Code Do Not Modify

jclass('JcTime', 'JObject', [], [f_timeLong = null], [], 'org.allbinary.business.time', class).

jmethod('JcTime', s, jclinit, [],
    [nop]).

    
jmethod('JcTime', s, jnew, [l_time],
    [ret(alloc('JcTime', jinit_JcTime, [l_time], false))]).

jmethod('JcTime', i, jinit_JcTime, [l_time],
    [ret(overload(this, [jinit_JcTime__1, jinit_JcTime__2], [['T'], ['J']], [l_time]))]).

jmethod('JcTime', i, jinit_JcTime__1, [l_time],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_timeLong), l_time)]).

    
jmethod('JcTime', i, jinit_JcTime__2, [l_time],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_timeLong), l_time)]).

    
jmethod('JcTime', i, jm_getLong, [],
    [nop,
        ret(fld(this, f_timeLong))]).

    
jmethod('JcTime', i, jm_getlong, [],
    [nop,
        ret(send(fld(this, f_timeLong), jm_longValue, []))]).

    
jmethod('JcTime', i, jm_toString, [],
    [nop,
        ret(send(send(this, jm_getLong, []), jm_toString, []))]).

