% Generated Code Do Not Modify

jclass('JcAutomaticCacheInterfaceFactory', 'JObject', [], [], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcAutomaticCacheInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcAutomaticCacheInterfaceFactory', s, jnew, [],
    [ret(alloc('JcAutomaticCacheInterfaceFactory', jinit_JcAutomaticCacheInterfaceFactory, [], false))]).

jmethod('JcAutomaticCacheInterfaceFactory', i, jinit_JcAutomaticCacheInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAutomaticCacheInterfaceFactory', s, jm_getInstance, [l_cacheableInterfaceFactoryInterface, l_cacheType, l_cachePolicy],
    [nop,
        throw(new('JcException', [cat(str("No such "), str(send(l_cacheType, jm_toString, [])))]))]).

