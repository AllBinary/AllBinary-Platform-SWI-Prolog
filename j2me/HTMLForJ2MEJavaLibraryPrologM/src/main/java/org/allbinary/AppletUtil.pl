% Generated Code Do Not Modify

jclass('JcAppletUtil', 'JObject', [], [], [], 'org.allbinary', class).

jmethod('JcAppletUtil', s, jclinit, [],
    [nop]).

    
jmethod('JcAppletUtil', s, jnew, [],
    [ret(alloc('JcAppletUtil', jinit_JcAppletUtil, [], false))]).

jmethod('JcAppletUtil', i, jinit_JcAppletUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAppletUtil', s, jm_isAppletLoader, [l_anyType],
    [nop,
        ret(false)]).

