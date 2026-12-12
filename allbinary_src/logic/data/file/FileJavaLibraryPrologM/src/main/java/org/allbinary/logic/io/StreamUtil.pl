% Generated Code Do Not Modify

jclass('JcStreamUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.io', class).

jmethod('JcStreamUtil', s, jclinit, [],
    [nop,
        set(sf('JcStreamUtil', 'instance'), new('JcStreamUtil', []))]).

    
jmethod('JcStreamUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStreamUtil', 'instance'))]).

    
jmethod('JcStreamUtil', s, jnew, [],
    [ret(alloc('JcStreamUtil', jinit_JcStreamUtil, [], false))]).

jmethod('JcStreamUtil', i, jinit_JcStreamUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStreamUtil', i, jm_get, [l_inputStream, l_outputStream, l_buffer],
    [nop,
        local(l_len, 0),
        while(true, [
            set(l_len, send(l_inputStream, jm_read, [l_buffer, 0, alen(l_buffer)])),
            if(ne(l_len, neg(i, 1)), [], [
                break]),
            do(send(l_outputStream, jm_write, [l_buffer, 0, l_len]))]),
        ret(l_outputStream)]).

    
jmethod('JcStreamUtil', i, jm_getByteArray, [l_inputStream, l_outputStream2, l_byteArray],
    [nop,
        local(l_outputStream, l_outputStream2),
        try([
            do(send(this, jm_get, [l_inputStream, l_outputStream, l_byteArray])),
            ret(send(l_outputStream, jm_toByteArray, []))], [c(['JcException'], l_e, [
            throw(l_e)])], [
            do(send(this, jm_close, [l_outputStream]))])]).

    
jmethod('JcStreamUtil', i, jm_close, [l_closeable],
    [nop,
        try([
            if(ne(l_closeable, null), [
                do(send(l_closeable, jm_close, []))], []),
            ret(true)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CLOSE), l_e])),
            ret(false)])], none)]).

