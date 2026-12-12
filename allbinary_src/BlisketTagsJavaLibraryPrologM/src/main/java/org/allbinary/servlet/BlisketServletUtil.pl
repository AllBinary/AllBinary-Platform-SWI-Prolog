% Generated Code Do Not Modify

jclass('JcBlisketServletUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.servlet', class).

jmethod('JcBlisketServletUtil', s, jclinit, [],
    [nop,
        set(sf('JcBlisketServletUtil', 'instance'), new('JcBlisketServletUtil', []))]).

jmethod('JcBlisketServletUtil', s, jnew, [],
    [ret(alloc('JcBlisketServletUtil', jinit_JcBlisketServletUtil, [], false))]).

jmethod('JcBlisketServletUtil', i, jinit_JcBlisketServletUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBlisketServletUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBlisketServletUtil', 'instance'))]).

    
jmethod('JcBlisketServletUtil', i, jm_init, [l_request],
    [nop,
        local(l_urlGlobals, new('JcAppUrlGlobals', [])),
        do(send(l_urlGlobals, jm_setWebappPath, [send(send(l_request, jm_getServletContext, []), jm_getRealPath, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])])),
        do(scall('JcURLGLOBALS', jm_init, [l_urlGlobals])),
        do(scall('JcWebappClassLoaderInfo', jm_setLoader, [send(send(this, jm_getClass, []), jm_getClassLoader, [])]))]).

