% Generated Code Do Not Modify

jclass('JcUserHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcUserHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcUserHelperFactory', 'CLASSNAME'), "admin.taghelpers.UserHelper"),
        set(sf('JcUserHelperFactory', 'FACTORYNAME'), "UserHelperFactory")]).

    
jmethod('JcUserHelperFactory', s, jnew, [],
    [ret(alloc('JcUserHelperFactory', jinit_JcUserHelperFactory, [], false))]).

jmethod('JcUserHelperFactory', i, jinit_JcUserHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUserHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcUserHelperFactory', 'FACTORYNAME'), sf('JcUserHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

