% Generated Code Do Not Modify

jclass('JcLockableFeature', 'JObject', [], [f_name = null], [], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcLockableFeature', s, jclinit, [],
    [nop]).

    
jmethod('JcLockableFeature', s, jnew, [l_name],
    [ret(alloc('JcLockableFeature', jinit_JcLockableFeature, [l_name], false))]).

jmethod('JcLockableFeature', i, jinit_JcLockableFeature, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcLockableFeature', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

