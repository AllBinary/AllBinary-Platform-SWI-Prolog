% Generated Code Do Not Modify

jclass('JcNoDebug', 'JObject', ['JcDebugInterface'], [], ['SINGLETON' = null], 'org.allbinary.debug', class).

jmethod('JcNoDebug', s, jclinit, [],
    [nop,
        set(sf('JcNoDebug', 'SINGLETON'), new('JcNoDebug', []))]).

jmethod('JcNoDebug', s, jnew, [],
    [ret(alloc('JcNoDebug', jinit_JcNoDebug, [], false))]).

jmethod('JcNoDebug', i, jinit_JcNoDebug, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNoDebug', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoDebug', 'SINGLETON'))]).

    
jmethod('JcNoDebug', i, jm_start, [],
    [nop]).

    
jmethod('JcNoDebug', i, jm_stop, [],
    [nop]).

    
jmethod('JcNoDebug', i, jm_getMaxTime, [],
    [nop,
        ret(10000)]).

    
jmethod('JcNoDebug', i, jm_getStartTime, [],
    [nop,
        ret(0)]).

    
jmethod('JcNoDebug', i, jm_isRunning, [],
    [nop,
        ret(false)]).

