% Generated Code Do Not Modify

jclass('JcPoolType', 'JObject', [], [f_cacheType = null], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcPoolType', s, jclinit, [],
    [nop]).

    
jmethod('JcPoolType', s, jnew, [l_cacheType],
    [ret(alloc('JcPoolType', jinit_JcPoolType, [l_cacheType], false))]).

jmethod('JcPoolType', i, jinit_JcPoolType, [l_cacheType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_cacheType), l_cacheType)]).

    
jmethod('JcPoolType', i, jm_getCacheType, [],
    [nop,
        ret(fld(this, f_cacheType))]).

    
jmethod('JcPoolType', i, jm_toString, [],
    [nop,
        local(l_POOL_TYPE, "PoolType: "),
        ret(cat(str(l_POOL_TYPE), str(send(send(this, jm_getCacheType, []), jm_toString, []))))]).

