% Generated Code Do Not Modify

jclass('JcSuperCrypt', 'JObject', [], [], ['KEYMAX' = 0], 'org.allbinary.logic.control.crypt', class).

jmethod('JcSuperCrypt', s, jclinit, [],
    [nop,
        set(sf('JcSuperCrypt', 'KEYMAX'), 0)]).

    
jmethod('JcSuperCrypt', s, jnew, [l_key],
    [ret(alloc('JcSuperCrypt', jinit_JcSuperCrypt, [l_key], false))]).

jmethod('JcSuperCrypt', i, jinit_JcSuperCrypt, [l_key],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSuperCrypt', i, jm_encrypt, [l_value],
    [nop,
        ret(null)]).

    
jmethod('JcSuperCrypt', i, jm_decrypt, [l_value],
    [nop,
        ret(null)]).

