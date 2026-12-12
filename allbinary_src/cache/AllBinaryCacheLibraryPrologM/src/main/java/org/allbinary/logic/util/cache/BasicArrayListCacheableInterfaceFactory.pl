% Generated Code Do Not Modify

jclass('JcBasicArrayListCacheableInterfaceFactory', 'JObject', ['JcCacheableInterfaceFactoryInterface'], [], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcBasicArrayListCacheableInterfaceFactory', s, jclinit, [],
    [nop]).

jmethod('JcBasicArrayListCacheableInterfaceFactory', s, jnew, [],
    [ret(alloc('JcBasicArrayListCacheableInterfaceFactory', jinit_JcBasicArrayListCacheableInterfaceFactory, [], false))]).

jmethod('JcBasicArrayListCacheableInterfaceFactory', i, jinit_JcBasicArrayListCacheableInterfaceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicArrayListCacheableInterfaceFactory', i, jm_getInstance, [l_key],
    [nop,
        ret(new('JcBasicArrayListCacheable', []))]).

