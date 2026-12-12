% Generated Code Do Not Modify

jclass('JcNoCacheableFactory', 'JObject', ['JcCacheableInterfaceFactoryInterface'], [], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcNoCacheableFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcNoCacheableFactory', s, jnew, [],
    [ret(alloc('JcNoCacheableFactory', jinit_JcNoCacheableFactory, [], false))]).

jmethod('JcNoCacheableFactory', i, jinit_JcNoCacheableFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNoCacheableFactory', i, jm_getInstance, [l_key],
    [nop,
        throw(new('JcException', ["This Factory Does Not"]))]).

