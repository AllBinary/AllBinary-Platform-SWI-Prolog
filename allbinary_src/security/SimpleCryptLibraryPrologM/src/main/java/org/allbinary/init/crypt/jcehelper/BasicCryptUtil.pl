% Generated Code Do Not Modify

jclass('JcBasicCryptUtil', 'JObject', [], [f_logUtil = null, f_tsUtil = null, f_XML_START = null], ['instance' = null], 'org.allbinary.init.crypt.jcehelper', class).

jmethod('JcBasicCryptUtil', s, jclinit, [],
    [nop,
        set(sf('JcBasicCryptUtil', 'instance'), new('JcBasicCryptUtil', []))]).

jmethod('JcBasicCryptUtil', s, jnew, [],
    [ret(alloc('JcBasicCryptUtil', jinit_JcBasicCryptUtil, [], false))]).

jmethod('JcBasicCryptUtil', i, jinit_JcBasicCryptUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_XML_START), "<?xml")]).

    
jmethod('JcBasicCryptUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicCryptUtil', 'instance'))]).

    
jmethod('JcBasicCryptUtil', i, jm_getDecryptedInputStream, [l_inputStream, l_cryptInterface],
    [nop,
        local(l_buffer, new('JcByteArrayOutputStream', [])),
        local(l_ch, 0),
        while(true, [
            set(l_ch, send(l_inputStream, jm_read, [])),
            if(eq(l_ch, neg(i, 1)), [
                break], []),
            do(send(l_buffer, jm_write, [l_ch]))]),
        local(l_decrypted, send(l_cryptInterface, jm_decrypt, [send(l_buffer, jm_toByteArray, [])])),
        local(l_decryptedString, rt(newString, [l_decrypted])),
        local(l_index, send(l_decryptedString, jm_indexOf, [fld(this, f_XML_START)])),
        if(cmp(gt, l_index, 0), [
            set(l_decryptedString, send(l_decryptedString, jm_substring, [l_index]))], []),
        ret(new('JcByteArrayInputStream', [send(fld(this, f_tsUtil), jm_getByteArray, [l_decryptedString])]))]).

