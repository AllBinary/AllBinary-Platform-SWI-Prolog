% Generated Code Do Not Modify

jclass('JcAbBasicCrypt', 'JObject', ['JcCryptInterface'], [f_cipher = null, f_secretKey = null, f_algorithm = null, f_key = null], [], 'org.allbinary.logic.system.security.crypt.jcehelper', class).

jmethod('JcAbBasicCrypt', s, jclinit, [],
    [nop]).

    
jmethod('JcAbBasicCrypt', s, jnew, [l_algorithm, l_key],
    [ret(alloc('JcAbBasicCrypt', jinit_JcAbBasicCrypt, [l_algorithm, l_key], false))]).

jmethod('JcAbBasicCrypt', i, jinit_JcAbBasicCrypt, [l_algorithm, l_key],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        try([
            set(fld(this, f_algorithm), l_algorithm),
            set(fld(this, f_key), send(l_key, jm_getBytes, [])),
            do(send(this, jm_init, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, "AbCrypt(alg,key)", l_e]))])], none)]).

    
jmethod('JcAbBasicCrypt', i, jm_init, [],
    [nop,
        try([
            local(l_sunJce, new('JcSunJCE', [])),
            do(scall('JcSecurity', jm_addProvider, [l_sunJce])),
            local(l_keySpec, send(scall('JcKeySpecFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_algorithm), fld(this, f_key)])),
            local(l_keyFactory, scall('JcSecretKeyFactory', jm_getInstance, [fld(this, f_algorithm)])),
            set(fld(this, f_secretKey), send(l_keyFactory, jm_generateSecret, [l_keySpec])),
            set(fld(this, f_cipher), scall('JcCipher', jm_getInstance, [fld(this, f_algorithm)]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, ["init Failed", this, fld(l_commonStrings, f_INIT), l_e]))])], none)]).

    
jmethod('JcAbBasicCrypt', i, jm_encrypt, [l_array],
    [nop,
        try([
            do(send(fld(this, f_cipher), jm_init, [sf('JcCipher', 'ENCRYPT_MODE'), fld(this, f_secretKey)])),
            local(l_ivArray, send(fld(this, f_secretKey), jm_getEncoded, [])),
            local(l_encrypted, send(fld(this, f_cipher), jm_doFinal, [l_array])),
            local(l_result, newarr([bin(i, add, alen(l_ivArray), alen(l_encrypted))], 0)),
            do(scall('JcPreLogUtil', jm_put, [cat(str("ivArray Length: "), str(alen(l_ivArray))), this, "encrypt"])),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_ivArray)), [do(pre(l_index, i, 1))], [
                set(idx(l_result, l_index), idx(l_ivArray, l_index))]),
            for([local(l_index, 0)], cmp(lt, l_index, alen(l_encrypted)), [do(pre(l_index, i, 1))], [
                set(idx(l_result, bin(i, add, l_index, alen(l_ivArray))), idx(l_encrypted, l_index))]),
            ret(l_result)], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["Encrypt Failed", this, "encrypt", l_e])),
            ret(null)])], none)]).

    
jmethod('JcAbBasicCrypt', i, jm_decrypt, [l_array],
    [nop,
        try([
            do(send(fld(this, f_cipher), jm_init, [sf('JcCipher', 'DECRYPT_MODE'), fld(this, f_secretKey)])),
            local(l_ivArray, newarr([8], 0)),
            for([local(l_index, 0)], cmp(lt, l_index, 8), [do(pre(l_index, i, 1))], [
                set(idx(l_ivArray, l_index), idx(l_array, l_index))]),
            do(scall('JcPreLogUtil', jm_put, [cat(str("ivArray Length: "), str(alen(l_ivArray))), this, "encrypt"])),
            local(l_result, newarr([bin(i, sub, alen(l_array), alen(l_ivArray))], 0)),
            for([local(l_index, alen(l_ivArray))], cmp(lt, l_index, alen(l_array)), [do(pre(l_index, i, 1))], [
                set(idx(l_result, bin(i, sub, l_index, alen(l_ivArray))), idx(l_array, l_index))]),
            local(l_decrypted, send(fld(this, f_cipher), jm_doFinal, [l_result])),
            ret(l_result)], [c(['JcException'], l_e, [
            do(scall('JcPreLogUtil', jm_putOE, ["decrypt Failed", this, "decrypt", l_e])),
            ret(null)])], none)]).

