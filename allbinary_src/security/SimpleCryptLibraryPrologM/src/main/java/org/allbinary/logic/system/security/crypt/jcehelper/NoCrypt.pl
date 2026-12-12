% Generated Code Do Not Modify

jclass('JcNoCrypt', 'JObject', ['JcCryptInterface'], [], [], 'org.allbinary.logic.system.security.crypt.jcehelper', class).

jmethod('JcNoCrypt', s, jclinit, [],
    [nop]).

jmethod('JcNoCrypt', s, jnew, [],
    [ret(alloc('JcNoCrypt', jinit_JcNoCrypt, [], false))]).

jmethod('JcNoCrypt', i, jinit_JcNoCrypt, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNoCrypt', i, jm_encrypt, [l_array],
    [nop,
        ret(l_array)]).

    
jmethod('JcNoCrypt', i, jm_decrypt, [l_array],
    [nop,
        ret(l_array)]).

