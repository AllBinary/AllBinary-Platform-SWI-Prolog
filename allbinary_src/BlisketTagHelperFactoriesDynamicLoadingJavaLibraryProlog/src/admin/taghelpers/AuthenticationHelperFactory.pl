% Generated Code Do Not Modify

jclass('JcAuthenticationHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcAuthenticationHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcAuthenticationHelperFactory', 'CLASSNAME'), "admin.taghelpers.AuthenticationHelper"),
        set(sf('JcAuthenticationHelperFactory', 'FACTORYNAME'), "AuthenticationHelperFactory")]).

    
jmethod('JcAuthenticationHelperFactory', s, jnew, [],
    [ret(alloc('JcAuthenticationHelperFactory', jinit_JcAuthenticationHelperFactory, [], false))]).

jmethod('JcAuthenticationHelperFactory', i, jinit_JcAuthenticationHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAuthenticationHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2], [['L:JcHashMap', 'L:JcPageContext'], ['L:JcHashMap', 'L:JcHttpServletRequest']], [l_hashMap, l_pageContext]))]).

jmethod('JcAuthenticationHelperFactory', i, jm_getInstance__1, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcAuthenticationHelperFactory', 'FACTORYNAME'), sf('JcAuthenticationHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

    
jmethod('JcAuthenticationHelperFactory', i, jm_getInstance__2, [l_hashMap, l_httpServletRequest],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcAuthenticationHelperFactory', 'FACTORYNAME'), sf('JcAuthenticationHelperFactory', 'CLASSNAME'), l_hashMap, l_httpServletRequest]))]).

