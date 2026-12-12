% Generated Code Do Not Modify

jclass('JcKeySpecFactory', 'JObject', [], [], ['DES' = null, 'DESEDE' = null], 'org.allbinary.logic.control.crypt.jcehelper', class).

jmethod('JcKeySpecFactory', s, jclinit, [],
    [nop,
        set(sf('JcKeySpecFactory', 'DES'), "DES"),
        set(sf('JcKeySpecFactory', 'DESEDE'), "DESede")]).

    
jmethod('JcKeySpecFactory', s, jnew, [],
    [ret(alloc('JcKeySpecFactory', jinit_JcKeySpecFactory, [], false))]).

jmethod('JcKeySpecFactory', i, jinit_JcKeySpecFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcKeySpecFactory', s, jm_getInstance, [l_algorithm, l_keyData],
    [nop,
        ret(null)]).

