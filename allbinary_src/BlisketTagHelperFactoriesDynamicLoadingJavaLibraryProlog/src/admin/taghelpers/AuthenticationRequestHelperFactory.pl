% Generated Code Do Not Modify

jclass('JcAuthenticationRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcAuthenticationRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcAuthenticationRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.AuthenticationRequestHelper"),
        set(sf('JcAuthenticationRequestHelperFactory', 'FACTORYNAME'), "AuthenticationRequestHelperFactory")]).

    
jmethod('JcAuthenticationRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcAuthenticationRequestHelperFactory', jinit_JcAuthenticationRequestHelperFactory, [], false))]).

jmethod('JcAuthenticationRequestHelperFactory', i, jinit_JcAuthenticationRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAuthenticationRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['L:JcHashMap', 'L:JcPageContext'], ['L:JcHashMap', 'L:JcHttpServletRequest']], [l_hashMap, l_pageContext]))]).

jmethod('JcAuthenticationRequestHelperFactory', i, jm_getInstance__1, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcAuthenticationRequestHelperFactory', 'FACTORYNAME'), sf('JcAuthenticationRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

    
jmethod('JcAuthenticationRequestHelperFactory', i, jm_getInstance__2, [l_hashMap, l_httpServletRequest],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcAuthenticationRequestHelperFactory', 'FACTORYNAME'), sf('JcAuthenticationRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_httpServletRequest]))]).

