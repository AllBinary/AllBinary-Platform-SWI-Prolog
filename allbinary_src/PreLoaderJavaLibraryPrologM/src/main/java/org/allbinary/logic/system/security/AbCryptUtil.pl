% Generated Code Do Not Modify

jclass('JcAbCryptUtil', 'JObject', [], [f_streamUtil = null], ['instance' = null], 'org.allbinary.logic.system.security', class).

jmethod('JcAbCryptUtil', s, jclinit, [],
    [nop,
        set(sf('JcAbCryptUtil', 'instance'), new('JcAbCryptUtil', []))]).

    
jmethod('JcAbCryptUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAbCryptUtil', 'instance'))]).

    
jmethod('JcAbCryptUtil', s, jnew, [],
    [ret(alloc('JcAbCryptUtil', jinit_JcAbCryptUtil, [], false))]).

jmethod('JcAbCryptUtil', i, jinit_JcAbCryptUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_streamUtil), scall('JcStreamUtil', jm_getInstance, []))]).

    
jmethod('JcAbCryptUtil', i, jm_decrypt, [l_inputStream, l_key],
    [nop,
        local(l_outputStream, null),
        try([
            set(l_outputStream, send(fld(this, f_streamUtil), jm_get, [l_inputStream, new('JcByteArrayOutputStream', []), newarr([16384], 0)])),
            local(l_abCrypt, new('JcAbCrypt', [fld(scall('JcKeySpecFactory', jm_getInstance, []), f_DESEDE)])),
            do(send(l_abCrypt, jm_init, [l_key])),
            ret(send(l_abCrypt, jm_decrypt, [send(l_outputStream, jm_toByteArray, [])]))], [], [
            do(send(fld(this, f_streamUtil), jm_close, [l_outputStream])),
            do(send(fld(this, f_streamUtil), jm_close, [l_inputStream]))])]).

