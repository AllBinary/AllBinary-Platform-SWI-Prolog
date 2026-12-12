% Generated Code Do Not Modify

jclass('JcSecretComposite', 'JcBaseSecretComposite', [], [f_byteUtil = null, f_cipher = null, f_secretKey = null, f_key = null], [], 'org.allbinary.logic.system.security.crypt.jcehelper', class).

jmethod('JcSecretComposite', s, jclinit, [],
    [nop,
        do(scall('JcBaseSecretComposite', jclinit, []))]).

    
jmethod('JcSecretComposite', s, jnew, [l_secretKey, l_cipher, l_key],
    [ret(alloc('JcSecretComposite', jinit_JcSecretComposite, [l_secretKey, l_cipher, l_key], false))]).

jmethod('JcSecretComposite', i, jinit_JcSecretComposite, [l_secretKey, l_cipher, l_key],
    [nop,
        do(nv(this, 'JcBaseSecretComposite', jinit_JcBaseSecretComposite, [])),
        set(fld(this, f_byteUtil), scall('JcByteUtil', jm_getInstance, [])),
        set(fld(this, f_secretKey), l_secretKey),
        set(fld(this, f_cipher), l_cipher),
        set(fld(this, f_key), l_key)]).

    
jmethod('JcSecretComposite', i, jm_encrypt, [l_array],
    [nop,
        set(l_array, send(this, jm_mutilate, [l_array])),
        do(send(fld(this, f_cipher), jm_init, [sf('JcCipher', 'ENCRYPT_MODE'), fld(this, f_secretKey)])),
        ret(send(fld(this, f_cipher), jm_doFinal, [l_array]))]).

    
jmethod('JcSecretComposite', i, jm_decrypt, [l_array],
    [nop,
        do(send(fld(this, f_cipher), jm_init, [sf('JcCipher', 'DECRYPT_MODE'), fld(this, f_secretKey)])),
        ret(send(this, jm_mutilate, [send(fld(this, f_cipher), jm_doFinal, [l_array])]))]).

    
jmethod('JcSecretComposite', i, jm_mutilate, [l_array],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_key))), [do(pre(l_index, i, 1))], [
            local(l_value, idx(fld(this, f_key), l_index)),
            if(and(cmp(lt, conv(i, l_value), 8), cmp(gt, conv(i, l_value), 0)), [
                set(l_array, send(fld(this, f_byteUtil), jm_xorByte, [l_array, conv(i, l_value)]))], [])]),
        ret(l_array)]).

