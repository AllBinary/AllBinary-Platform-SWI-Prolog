% Generated Code Do Not Modify

jclass('JcAbCrypt', 'JObject', [], [], [], 'org.allbinary.logic.control.crypt.jcehelper', class).

jmethod('JcAbCrypt', s, jclinit, [],
    [nop]).

    
jmethod('JcAbCrypt', s, jnew, [l_algorithm, l_key],
    [ret(alloc('JcAbCrypt', jinit_JcAbCrypt, [l_algorithm, l_key], false))]).

jmethod('JcAbCrypt', i, jinit_JcAbCrypt, [l_algorithm, l_key],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAbCrypt', i, jm_encrypt, [l_array],
    [nop,
        ret(null)]).

    
jmethod('JcAbCrypt', i, jm_decrypt, [l_array],
    [nop,
        ret(null)]).

    
jmethod('JcAbCrypt', i, jm_mutilate, [l_array],
    [nop,
        ret(null)]).

