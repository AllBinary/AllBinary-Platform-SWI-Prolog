% Generated Code Do Not Modify

jclass('JcAppletUtil', 'JObject', [], [], ['applet' = false], 'org.allbinary', class).

jmethod('JcAppletUtil', s, jclinit, [],
    [nop,
        set(sf('JcAppletUtil', 'applet'), false)]).

    
jmethod('JcAppletUtil', s, jnew, [],
    [ret(alloc('JcAppletUtil', jinit_JcAppletUtil, [], false))]).

jmethod('JcAppletUtil', i, jinit_JcAppletUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAppletUtil', s, jm_setApplet, [],
    [nop,
        set(sf('JcAppletUtil', 'applet'), true)]).

    
jmethod('JcAppletUtil', s, jm_isAppletLoader, [l_anyType],
    [nop,
        ret(sf('JcAppletUtil', 'applet'))]).

