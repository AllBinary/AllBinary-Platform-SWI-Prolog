% Generated Code Do Not Modify

jclass('JcPartnerIdentifierFileUtil', 'JObject', [], [f_logUtil = null, f_FILE_NAME = null], ['instance' = null], 'org.allbinary.logic.system.security.licensing', class).

jmethod('JcPartnerIdentifierFileUtil', s, jclinit, [],
    [nop,
        set(sf('JcPartnerIdentifierFileUtil', 'instance'), new('JcPartnerIdentifierFileUtil', []))]).

jmethod('JcPartnerIdentifierFileUtil', s, jnew, [],
    [ret(alloc('JcPartnerIdentifierFileUtil', jinit_JcPartnerIdentifierFileUtil, [], false))]).

jmethod('JcPartnerIdentifierFileUtil', i, jinit_JcPartnerIdentifierFileUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_FILE_NAME), "partner.txt")]).

    
jmethod('JcPartnerIdentifierFileUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPartnerIdentifierFileUtil', 'instance'))]).

    
jmethod('JcPartnerIdentifierFileUtil', i, jm_get, [],
    [nop,
        try([
            local(l_resourceUtil, scall('JcResourceUtil', jm_getInstance, [])),
            local(l_inputStream, send(l_resourceUtil, jm_getResourceAsStream, [fld(this, f_FILE_NAME)])),
            local(l_inputStreamReader, new('JcInputStreamReader', [l_inputStream])),
            local(l_chars, newarr([30], 0)),
            local(l_size, send(l_inputStreamReader, jm_read, [l_chars])),
            local(l_partnerString, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
            if(cmp(gt, l_size, 0), [
                set(l_partnerString, rt(newString, [l_chars, 0, l_size]))], []),
            do(send(l_inputStreamReader, jm_close, [])),
            ret(l_partnerString)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET), l_e])),
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING))])], none)]).

