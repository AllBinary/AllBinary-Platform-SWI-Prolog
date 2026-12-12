% Generated Code Do Not Modify

jclass('JcLockedUtil', 'JObject', ['JcLockedUtilInterface'], [], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLockedUtil', s, jclinit, [],
    [nop,
        set(sf('JcLockedUtil', 'instance'), new('JcLockedUtil', []))]).

jmethod('JcLockedUtil', s, jnew, [],
    [ret(alloc('JcLockedUtil', jinit_JcLockedUtil, [], false))]).

jmethod('JcLockedUtil', i, jinit_JcLockedUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLockedUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLockedUtil', 'instance'))]).

    
jmethod('JcLockedUtil', i, jm_isLocked, [],
    [nop,
        ret(false)]).

    
jmethod('JcLockedUtil', i, jm_isLockedFeature, [l_lockableFeatrue],
    [nop,
        ret(false)]).

