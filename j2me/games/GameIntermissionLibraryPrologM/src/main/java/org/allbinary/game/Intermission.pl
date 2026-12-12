% Generated Code Do Not Modify

jclass('JcIntermission', 'JObject', ['JcIntermissionInterface'], [f_enabled = false, f_timeElapsedHelper = null, f_intermissionEnableListener = null], [], 'org.allbinary.game', class).

jmethod('JcIntermission', s, jclinit, [],
    [nop]).

    
jmethod('JcIntermission', s, jnew, [],
    [ret(alloc('JcIntermission', jinit_JcIntermission, [], false))]).

jmethod('JcIntermission', i, jinit_JcIntermission, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_timeElapsedHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_intermissionEnableListener), scall('JcNullIntermissionEnableListener', jm_getInstance, []))]).

    
jmethod('JcIntermission', i, jm_setListener, [l_enableListener],
    [nop,
        set(fld(this, f_intermissionEnableListener), l_enableListener)]).

    
jmethod('JcIntermission', i, jm_getTimeDelayHelper, [],
    [nop,
        ret(fld(this, f_timeElapsedHelper))]).

    
jmethod('JcIntermission', i, jm_setEnabled, [l_enabled],
    [nop,
        set(fld(this, f_enabled), l_enabled),
        if(send(this, jm_isEnabled, []), [
            do(send(send(this, jm_getTimeDelayHelper, []), jm_setStartTimeTNT, []))], []),
        do(send(fld(this, f_intermissionEnableListener), jm_notifyIntermission, [l_enabled]))]).

    
jmethod('JcIntermission', i, jm_isEnabled, [],
    [nop,
        ret(fld(this, f_enabled))]).

