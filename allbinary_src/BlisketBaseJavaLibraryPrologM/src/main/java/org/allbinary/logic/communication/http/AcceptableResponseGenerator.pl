% Generated Code Do Not Modify

jclass('JcAcceptableResponseGenerator', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.communication.http', class).

jmethod('JcAcceptableResponseGenerator', s, jclinit, [],
    [nop,
        set(sf('JcAcceptableResponseGenerator', 'instance'), new('JcAcceptableResponseGenerator', []))]).

    
jmethod('JcAcceptableResponseGenerator', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAcceptableResponseGenerator', 'instance'))]).

    
jmethod('JcAcceptableResponseGenerator', s, jnew, [],
    [ret(alloc('JcAcceptableResponseGenerator', jinit_JcAcceptableResponseGenerator, [], false))]).

jmethod('JcAcceptableResponseGenerator', i, jinit_JcAcceptableResponseGenerator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcAcceptableResponseGenerator', i, jm_get, [l_httpServletRequest],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_acceptableResponseUtil, scall('JcAcceptableResponseUtil', jm_getInstance, [])),
            local(l_acceptable, send(l_httpServletRequest, jm_getHeader, ["accept"])),
            local(l_result, send(l_acceptableResponseUtil, jm_getTagName, [0])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTP)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Request Type: "), str(l_acceptable)), this, fld(l_commonStrings, f_GET)]))], []),
            if(ne(l_acceptable, null), [
                local(l_size, send(l_acceptableResponseUtil, jm_size, [])),
                for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                    if(eq(send(l_acceptable, jm_compareTo, [send(l_acceptableResponseUtil, jm_get, [l_index])]), 0), [
                        set(l_result, send(l_acceptableResponseUtil, jm_getTagName, [l_index]))], [])])], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTP)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Response Type: "), str(l_result)), this, fld(l_commonStrings, f_GET)]))], []),
            ret(l_result)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_HTTPERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET), l_e]))], []),
            throw(l_e)])], none)]).

