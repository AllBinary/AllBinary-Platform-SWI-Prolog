% Generated Code Do Not Modify

jclass('JcAbCrypt', 'JObject', ['JcCryptInterface'], [f_tsUtil = null, f_secretComposite = null, f_algorithm = null], [], 'org.allbinary.logic.system.security.crypt.jcehelper', class).

jmethod('JcAbCrypt', s, jclinit, [],
    [nop]).

    
jmethod('JcAbCrypt', s, jnew, [l_algorithm],
    [ret(alloc('JcAbCrypt', jinit_JcAbCrypt, [l_algorithm], false))]).

jmethod('JcAbCrypt', i, jinit_JcAbCrypt, [l_algorithm],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_secretComposite), sf('JcBaseSecretComposite', 'NULL_SECRET_COMPOSITE')),
        set(fld(this, f_algorithm), l_algorithm)]).

    
jmethod('JcAbCrypt', i, jm_init, [l_keyAsString],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            try([
                do(scall('JcSecurity', jm_addProvider, [new('JcBouncyCastleProvider', [])]))], [c(['JcException'], l_e, [
                do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_INIT), l_e]))])], none),
            local(l_key, send(fld(this, f_tsUtil), jm_getByteArray, [l_keyAsString])),
            local(l_keySpec, send(scall('JcKeySpecFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_algorithm), l_key])),
            local(l_keyFactory, scall('JcSecretKeyFactory', jm_getInstance, [fld(this, f_algorithm)])),
            local(l_secretKey, send(l_keyFactory, jm_generateSecret, [l_keySpec])),
            local(l_cipher, scall('JcCipher', jm_getInstance, [fld(this, f_algorithm)])),
            set(fld(this, f_secretComposite), new('JcSecretComposite', [l_secretKey, l_cipher, l_key]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["init Failed", this, fld(l_commonStrings, f_INIT), l_e]))])], none)]).

    
jmethod('JcAbCrypt', i, jm_encrypt, [l_array],
    [nop,
        try([
            ret(send(fld(this, f_secretComposite), jm_encrypt, [l_array]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["Encrypt Failed", this, "encrypt", l_e])),
            ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY))])], none)]).

    
jmethod('JcAbCrypt', i, jm_decrypt, [l_array],
    [nop,
        try([
            ret(send(fld(this, f_secretComposite), jm_decrypt, [l_array]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["decrypt Failed", this, "decrypt", l_e])),
            ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY))])], none)]).

