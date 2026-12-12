% Generated Code Do Not Modify

jclass('JcPoolInterfaceFactory', 'JObject', [], [], [], 'org.allbinary.logic.util.cache', class).

jmethod('JcPoolInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcPoolInterfaceFactory', s, jnew, [],
    [ret(alloc('JcPoolInterfaceFactory', jinit_JcPoolInterfaceFactory, [], false))]).

jmethod('JcPoolInterfaceFactory', i, jinit_JcPoolInterfaceFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPoolInterfaceFactory', s, jm_getInstance, [l_cacheableInterfaceFactoryInterface, l_poolType, l_cachePolicy],
    [nop,
        throw(new('JcException', [cat(str("No Such PoolType: "), str(send(l_poolType, jm_toString, [])))]))]).

