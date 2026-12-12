% Generated Code Do Not Modify

jclass('JcWebAppUrlGlobals', 'JcUrlGlobalsInterface', [], [f_path = null, f_isWebappPathSet = false], [], 'org.allbinary.globals', class).

jmethod('JcWebAppUrlGlobals', s, jclinit, [],
    [nop,
        do(scall('JcUrlGlobalsInterface', jclinit, []))]).

jmethod('JcWebAppUrlGlobals', s, jnew, [],
    [ret(alloc('JcWebAppUrlGlobals', jinit_JcWebAppUrlGlobals, [], false))]).

jmethod('JcWebAppUrlGlobals', i, jinit_JcWebAppUrlGlobals, [],
    [do(nv(this, 'JcUrlGlobalsInterface', jinit_JcUrlGlobalsInterface, [])),
        set(fld(this, f_isWebappPathSet), false)]).

    
jmethod('JcWebAppUrlGlobals', i, jm_isTestingMode, [],
    [nop,
        ret(send(scall('JcInitInfo', jm_getInstance, []), jm_isTesting, []))]).

    
jmethod('JcWebAppUrlGlobals', i, jm_getWebappPath, [],
    [nop,
        ret(fld(this, f_path))]).

    
jmethod('JcWebAppUrlGlobals', i, jm_setWebappPath, [l_path],
    [nop,
        set(l_path, l_path),
        set(fld(this, f_isWebappPathSet), true)]).

    
jmethod('JcWebAppUrlGlobals', i, jm_getTestHtmlPath, [],
    [nop,
        ret(send(scall('JcInitInfo', jm_getInstance, []), jm_getTestHtmlPath, []))]).

    
jmethod('JcWebAppUrlGlobals', i, jm_getMainPath, [],
    [nop,
        local(l_mainPath, send(scall('JcInitInfo', jm_getInstance, []), jm_getMainPath, [])),
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_mainPath])), [
            ret(l_mainPath)], [
            if(fld(this, f_isWebappPathSet), [
            ret(send(this, jm_getWebappPath, []))], [
            throw(new('JcException', ["Webapp Path is not set"]))])])]).

