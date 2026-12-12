% Generated Code Do Not Modify

jclass('JcLockableFeatureFactory', 'JObject', [], [f_list = null], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLockableFeatureFactory', s, jclinit, [],
    [nop,
        set(sf('JcLockableFeatureFactory', 'instance'), new('JcLockableFeatureFactory', []))]).

jmethod('JcLockableFeatureFactory', s, jnew, [],
    [ret(alloc('JcLockableFeatureFactory', jinit_JcLockableFeatureFactory, [], false))]).

jmethod('JcLockableFeatureFactory', i, jinit_JcLockableFeatureFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcLockableFeatureFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLockableFeatureFactory', 'instance'))]).

    
jmethod('JcLockableFeatureFactory', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

