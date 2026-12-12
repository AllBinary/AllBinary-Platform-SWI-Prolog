% Generated Code Do Not Modify

jclass('JcUrlGlobalsInterface', 'JObject', [], [], [], 'org.allbinary.globals', class).

jmethod('JcUrlGlobalsInterface', s, jclinit, [],
    [nop]).

jmethod('JcUrlGlobalsInterface', s, jnew, [],
    [ret(alloc('JcUrlGlobalsInterface', jinit_JcUrlGlobalsInterface, [], false))]).

jmethod('JcUrlGlobalsInterface', i, jinit_JcUrlGlobalsInterface, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUrlGlobalsInterface', i, jm_getMainPath, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcUrlGlobalsInterface', i, jm_getTestHtmlPath, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcUrlGlobalsInterface', i, jm_getWebappPath, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcUrlGlobalsInterface', i, jm_isTestingMode, [],
    [nop,
        ret(false)]).

