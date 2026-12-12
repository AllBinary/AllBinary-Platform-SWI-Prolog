% Generated Code Do Not Modify

jclass('JcURLGLOBALS', 'JObject', [], [], ['urlGlobalsInterface' = null], 'org.allbinary.globals', class).

jmethod('JcURLGLOBALS', s, jclinit, [],
    [nop,
        set(sf('JcURLGLOBALS', 'urlGlobalsInterface'), sf('JcAppUrlGlobals', 'NULL_APP_URL_GLOBALS'))]).

jmethod('JcURLGLOBALS', s, jnew, [],
    [ret(alloc('JcURLGLOBALS', jinit_JcURLGLOBALS, [], false))]).

jmethod('JcURLGLOBALS', i, jinit_JcURLGLOBALS, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcURLGLOBALS', s, jm_init, [l_urlGlobalsInterface],
    [nop,
        set(sf('JcURLGLOBALS', 'urlGlobalsInterface'), l_urlGlobalsInterface)]).

    
jmethod('JcURLGLOBALS', s, jm_isTestingMode, [],
    [nop,
        ret(send(sf('JcURLGLOBALS', 'urlGlobalsInterface'), jm_isTestingMode, []))]).

    
jmethod('JcURLGLOBALS', s, jm_getWebappPath, [],
    [nop,
        ret(send(sf('JcURLGLOBALS', 'urlGlobalsInterface'), jm_getWebappPath, []))]).

    
jmethod('JcURLGLOBALS', s, jm_getTestHtmlPath, [],
    [nop,
        ret(send(sf('JcURLGLOBALS', 'urlGlobalsInterface'), jm_getTestHtmlPath, []))]).

    
jmethod('JcURLGLOBALS', s, jm_getMainPath, [],
    [nop,
        ret(send(sf('JcURLGLOBALS', 'urlGlobalsInterface'), jm_getMainPath, []))]).

