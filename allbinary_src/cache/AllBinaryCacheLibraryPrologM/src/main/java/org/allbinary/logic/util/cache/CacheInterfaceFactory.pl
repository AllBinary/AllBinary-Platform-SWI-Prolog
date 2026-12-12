% Generated Code Do Not Modify

jclass('JcCacheInterfaceFactory', 'JObject', [], [], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcCacheInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCacheInterfaceFactory', s, jnew, [],
    [ret(alloc('JcCacheInterfaceFactory', jinit_JcCacheInterfaceFactory, [], false))]).

jmethod('JcCacheInterfaceFactory', i, jinit_JcCacheInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCacheInterfaceFactory', s, jm_getInstance, [l_cacheType, l_cachePolicy],
    [nop,
        throw(new('JcException', [cat(str("No such "), str(send(l_cacheType, jm_toString, [])))]))]).

