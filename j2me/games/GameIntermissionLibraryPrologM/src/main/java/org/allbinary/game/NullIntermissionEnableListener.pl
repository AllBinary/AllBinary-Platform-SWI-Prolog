% Generated Code Do Not Modify

jclass('JcNullIntermissionEnableListener', 'JObject', ['JcIntermissionEnableListenerInterface'], [], ['SINGLETON' = null], 'org.allbinary.game', class).

jmethod('JcNullIntermissionEnableListener', s, jclinit, [],
    [nop,
        set(sf('JcNullIntermissionEnableListener', 'SINGLETON'), new('JcNullIntermissionEnableListener', []))]).

    
jmethod('JcNullIntermissionEnableListener', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullIntermissionEnableListener', 'SINGLETON'))]).

    
jmethod('JcNullIntermissionEnableListener', s, jnew, [],
    [ret(alloc('JcNullIntermissionEnableListener', jinit_JcNullIntermissionEnableListener, [], false))]).

jmethod('JcNullIntermissionEnableListener', i, jinit_JcNullIntermissionEnableListener, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullIntermissionEnableListener', i, jm_notifyIntermission, [l_enable],
    [nop]).

