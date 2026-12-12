% Generated Code Do Not Modify

jclass('JcBasicTextEmailHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcBasicTextEmailHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicTextEmailHelperFactory', 'CLASSNAME'), "admin.taghelpers.BasicTextEmailHelper"),
        set(sf('JcBasicTextEmailHelperFactory', 'FACTORYNAME'), "BasicTextEmailHelperFactory")]).

    
jmethod('JcBasicTextEmailHelperFactory', s, jnew, [],
    [ret(alloc('JcBasicTextEmailHelperFactory', jinit_JcBasicTextEmailHelperFactory, [], false))]).

jmethod('JcBasicTextEmailHelperFactory', i, jinit_JcBasicTextEmailHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicTextEmailHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcBasicTextEmailHelperFactory', 'FACTORYNAME'), sf('JcBasicTextEmailHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

