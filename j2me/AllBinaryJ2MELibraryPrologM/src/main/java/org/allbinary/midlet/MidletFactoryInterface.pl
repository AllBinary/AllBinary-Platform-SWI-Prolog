% Generated Code Do Not Modify

jclass('JcMidletFactoryInterface', 'JObject', [], [], [], 'org.allbinary.midlet', class).

jmethod('JcMidletFactoryInterface', s, jclinit, [],
    [nop]).

jmethod('JcMidletFactoryInterface', s, jnew, [],
    [ret(alloc('JcMidletFactoryInterface', jinit_JcMidletFactoryInterface, [], false))]).

jmethod('JcMidletFactoryInterface', i, jinit_JcMidletFactoryInterface, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMidletFactoryInterface', i, jm_getInstance, [],
    [nop,
        ret(scall('JcAllBinaryMidlet', jm_getNullInstance, []))]).

