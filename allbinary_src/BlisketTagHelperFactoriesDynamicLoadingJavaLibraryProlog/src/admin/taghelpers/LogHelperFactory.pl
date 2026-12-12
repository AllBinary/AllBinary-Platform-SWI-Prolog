% Generated Code Do Not Modify

jclass('JcLogHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcLogHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcLogHelperFactory', 'CLASSNAME'), "admin.taghelpers.LogHelper"),
        set(sf('JcLogHelperFactory', 'FACTORYNAME'), "LogelperFactory")]).

    
jmethod('JcLogHelperFactory', s, jnew, [],
    [ret(alloc('JcLogHelperFactory', jinit_JcLogHelperFactory, [], false))]).

jmethod('JcLogHelperFactory', i, jinit_JcLogHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcLogHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcLogHelperFactory', 'FACTORYNAME'), sf('JcLogHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

