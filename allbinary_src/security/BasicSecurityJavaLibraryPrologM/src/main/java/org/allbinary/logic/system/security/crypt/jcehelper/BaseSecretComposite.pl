% Generated Code Do Not Modify

jclass('JcBaseSecretComposite', 'JObject', [], [], ['NULL_SECRET_COMPOSITE' = null], 'org.allbinary.logic.system.security.crypt.jcehelper', class).

jmethod('JcBaseSecretComposite', s, jclinit, [],
    [nop,
        set(sf('JcBaseSecretComposite', 'NULL_SECRET_COMPOSITE'), new('JcBaseSecretComposite', []))]).

jmethod('JcBaseSecretComposite', s, jnew, [],
    [ret(alloc('JcBaseSecretComposite', jinit_JcBaseSecretComposite, [], false))]).

jmethod('JcBaseSecretComposite', i, jinit_JcBaseSecretComposite, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBaseSecretComposite', i, jm_encrypt, [l_array],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY))]).

    
jmethod('JcBaseSecretComposite', i, jm_decrypt, [l_array],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY))]).

