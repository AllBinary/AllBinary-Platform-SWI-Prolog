% Generated Code Do Not Modify

jclass('JcValidatedViewHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'taghelpers', class).

jmethod('JcValidatedViewHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcValidatedViewHelperFactory', 'CLASSNAME'), "taghelpers.ValidationViewHelper"),
        set(sf('JcValidatedViewHelperFactory', 'FACTORYNAME'), "taghelpers.ValidationViewHelperFactory")]).

    
jmethod('JcValidatedViewHelperFactory', s, jnew, [],
    [ret(alloc('JcValidatedViewHelperFactory', jinit_JcValidatedViewHelperFactory, [], false))]).

jmethod('JcValidatedViewHelperFactory', i, jinit_JcValidatedViewHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcValidatedViewHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcValidatedViewHelperFactory', 'FACTORYNAME'), sf('JcValidatedViewHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

