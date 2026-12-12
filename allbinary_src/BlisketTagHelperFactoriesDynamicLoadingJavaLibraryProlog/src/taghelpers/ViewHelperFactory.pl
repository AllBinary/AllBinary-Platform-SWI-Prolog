% Generated Code Do Not Modify

jclass('JcViewHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'taghelpers', class).

jmethod('JcViewHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcViewHelperFactory', 'CLASSNAME'), "taghelpers.ViewHelper"),
        set(sf('JcViewHelperFactory', 'FACTORYNAME'), "taghelpers.ViewHelperFactory")]).

    
jmethod('JcViewHelperFactory', s, jnew, [],
    [ret(alloc('JcViewHelperFactory', jinit_JcViewHelperFactory, [], false))]).

jmethod('JcViewHelperFactory', i, jinit_JcViewHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcViewHelperFactory', i, jm_getInstance, [l_propertiesHashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcViewHelperFactory', 'FACTORYNAME'), sf('JcViewHelperFactory', 'CLASSNAME'), l_propertiesHashMap, l_pageContext]))]).

