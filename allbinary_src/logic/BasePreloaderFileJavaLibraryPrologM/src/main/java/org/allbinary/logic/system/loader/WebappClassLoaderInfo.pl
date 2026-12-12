% Generated Code Do Not Modify

jclass('JcWebappClassLoaderInfo', 'JObject', [], [], ['classLoader' = null], 'org.allbinary.logic.system.loader', class).

jmethod('JcWebappClassLoaderInfo', s, jclinit, [],
    [nop,
        set(sf('JcWebappClassLoaderInfo', 'classLoader'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcWebappClassLoaderInfo', s, jnew, [],
    [ret(alloc('JcWebappClassLoaderInfo', jinit_JcWebappClassLoaderInfo, [], false))]).

jmethod('JcWebappClassLoaderInfo', i, jinit_JcWebappClassLoaderInfo, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWebappClassLoaderInfo', s, jm_setLoader, [l_classLoader],
    [nop,
        set(sf('JcWebappClassLoaderInfo', 'classLoader'), l_classLoader)]).

    
jmethod('JcWebappClassLoaderInfo', s, jm_getLoader, [],
    [nop,
        ret(sf('JcWebappClassLoaderInfo', 'classLoader'))]).

