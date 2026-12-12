% Generated Code Do Not Modify

jclass('JcBasicCrypt', 'JObject', ['JcCryptInterface'], [f_byteUtil = null, f_key = null], [], 'org.allbinary.logic.system.security.crypt.jcehelper', class).

jmethod('JcBasicCrypt', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicCrypt', s, jnew, [l_keyAsString],
    [ret(alloc('JcBasicCrypt', jinit_JcBasicCrypt, [l_keyAsString], false))]).

jmethod('JcBasicCrypt', i, jinit_JcBasicCrypt, [l_keyAsString],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_byteUtil), scall('JcByteUtil', jm_getInstance, [])),
        local(l_key, fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY)),
        try([
            set(l_key, send(scall('JcTsUtil', jm_getInstance, []), jm_getByteArray, [l_keyAsString]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, "AbCrypt(alg,key)", l_e]))])], none),
        set(fld(this, f_key), l_key)]).

    
jmethod('JcBasicCrypt', i, jm_encrypt, [l_array],
    [nop,
        try([
            ret(send(this, jm_mutilate, [l_array]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["Encrypt Failed", this, "encrypt", l_e])),
            ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY))])], none)]).

    
jmethod('JcBasicCrypt', i, jm_decrypt, [l_array],
    [nop,
        try([
            ret(send(this, jm_mutilate, [l_array]))], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["decrypt Failed", this, "decrypt", l_e])),
            ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_BYTE_ARRAY))])], none)]).

    
jmethod('JcBasicCrypt', i, jm_mutilate, [l_array],
    [nop,
        local(l_value, 0),
        for([local(l_index, 0)], cmp(lt, l_index, alen(fld(this, f_key))), [do(pre(l_index, i, 1))], [
            set(l_value, idx(fld(this, f_key), l_index)),
            set(l_array, send(fld(this, f_byteUtil), jm_xor, [l_array, l_value]))]),
        ret(l_array)]).

