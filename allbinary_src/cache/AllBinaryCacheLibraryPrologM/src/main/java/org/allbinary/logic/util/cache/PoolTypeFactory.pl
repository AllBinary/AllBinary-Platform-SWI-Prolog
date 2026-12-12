% Generated Code Do Not Modify

jclass('JcPoolTypeFactory', 'JObject', [], [f_VECTOR_POOL = null], ['instance' = null], 'org.allbinary.logic.util.cache', class).

jmethod('JcPoolTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcPoolTypeFactory', 'instance'), new('JcPoolTypeFactory', []))]).

jmethod('JcPoolTypeFactory', s, jnew, [],
    [ret(alloc('JcPoolTypeFactory', jinit_JcPoolTypeFactory, [], false))]).

jmethod('JcPoolTypeFactory', i, jinit_JcPoolTypeFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_VECTOR_POOL), new('JcPoolType', [fld(scall('JcCacheTypeFactory', jm_getInstance, []), f_NO_CACHE)]))]).

    
jmethod('JcPoolTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPoolTypeFactory', 'instance'))]).

