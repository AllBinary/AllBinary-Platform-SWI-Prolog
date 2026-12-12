% Generated Code Do Not Modify

jclass('JcAppUrlGlobals', 'JcUrlGlobalsInterface', [], [f_path = null], ['NULL_APP_URL_GLOBALS' = null], 'org.allbinary.globals', class).

jmethod('JcAppUrlGlobals', s, jclinit, [],
    [nop,
        do(scall('JcUrlGlobalsInterface', jclinit, [])),
        set(sf('JcAppUrlGlobals', 'NULL_APP_URL_GLOBALS'), new('JcAppUrlGlobals', []))]).

jmethod('JcAppUrlGlobals', s, jnew, [],
    [ret(alloc('JcAppUrlGlobals', jinit_JcAppUrlGlobals, [], false))]).

jmethod('JcAppUrlGlobals', i, jinit_JcAppUrlGlobals, [],
    [do(nv(this, 'JcUrlGlobalsInterface', jinit_JcUrlGlobalsInterface, [])),
        set(fld(this, f_path), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcAppUrlGlobals', i, jm_isTestingMode, [],
    [nop,
        ret(false)]).

    
jmethod('JcAppUrlGlobals', i, jm_getWebappPath, [],
    [nop,
        ret(fld(this, f_path))]).

    
jmethod('JcAppUrlGlobals', i, jm_setWebappPath, [l_path],
    [nop,
        set(fld(this, f_path), l_path),
        if(not(or(send(fld(this, f_path), jm_endsWith, [jesc("\\\\")]), send(fld(this, f_path), jm_endsWith, ["/"]))), [
            set(fld(this, f_path), cat(str(fld(this, f_path)), str(jesc("\\\\"))))], [])]).

    
jmethod('JcAppUrlGlobals', i, jm_getTestHtmlPath, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcAppUrlGlobals', i, jm_getMainPath, [],
    [nop,
        ret(fld(this, f_path))]).

