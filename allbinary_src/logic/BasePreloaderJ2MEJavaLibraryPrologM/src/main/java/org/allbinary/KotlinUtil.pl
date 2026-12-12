% Generated Code Do Not Modify

jclass('JcKotlinUtil', 'JObject', [], [], [], 'org.allbinary', class).

jmethod('JcKotlinUtil', s, jclinit, [],
    [nop]).

jmethod('JcKotlinUtil', s, jnew, [],
    [ret(alloc('JcKotlinUtil', jinit_JcKotlinUtil, [], false))]).

jmethod('JcKotlinUtil', i, jinit_JcKotlinUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcKotlinUtil', s, jm_isKotlin, [],
    [nop,
        ret(false)]).

    
jmethod('JcKotlinUtil', s, jm_getShortName, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

