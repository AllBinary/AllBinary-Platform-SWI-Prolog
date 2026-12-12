% Generated Code Do Not Modify

jclass('JcCachePolicy', 'JObject', [], [f_name = null, f_maxTime = 0, f_maxSize = 0], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcCachePolicy', s, jclinit, [],
    [nop]).

    
jmethod('JcCachePolicy', s, jnew, [l_name, l_maxTime, l_maxSize],
    [ret(alloc('JcCachePolicy', jinit_JcCachePolicy, [l_name, l_maxTime, l_maxSize], false))]).

jmethod('JcCachePolicy', i, jinit_JcCachePolicy, [l_name, l_maxTime, l_maxSize],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name),
        do(send(this, jm_setMaxTime, [l_maxTime])),
        do(send(this, jm_setMaxSize, [l_maxSize]))]).

    
jmethod('JcCachePolicy', i, jm_getMaxTime, [],
    [nop,
        ret(fld(this, f_maxTime))]).

    
jmethod('JcCachePolicy', i, jm_setMaxTime, [l_maxTime],
    [nop,
        set(fld(this, f_maxTime), l_maxTime)]).

    
jmethod('JcCachePolicy', i, jm_getMaxSize, [],
    [nop,
        ret(fld(this, f_maxSize))]).

    
jmethod('JcCachePolicy', i, jm_setMaxSize, [l_maxSize],
    [nop,
        set(fld(this, f_maxSize), l_maxSize)]).

    
jmethod('JcCachePolicy', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

