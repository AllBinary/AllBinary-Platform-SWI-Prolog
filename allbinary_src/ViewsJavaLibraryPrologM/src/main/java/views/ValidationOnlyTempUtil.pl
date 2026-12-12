% Generated Code Do Not Modify

jclass('JcValidationOnlyTempUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'views', class).

jmethod('JcValidationOnlyTempUtil', s, jclinit, [],
    [nop,
        set(sf('JcValidationOnlyTempUtil', 'instance'), new('JcValidationOnlyTempUtil', []))]).

    
jmethod('JcValidationOnlyTempUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcValidationOnlyTempUtil', 'instance'))]).

    
jmethod('JcValidationOnlyTempUtil', s, jnew, [],
    [ret(alloc('JcValidationOnlyTempUtil', jinit_JcValidationOnlyTempUtil, [], false))]).

jmethod('JcValidationOnlyTempUtil', i, jinit_JcValidationOnlyTempUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcValidationOnlyTempUtil', i, jm_view, [l_validationComponentInterface],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("View Name: "), str(send(send(l_validationComponentInterface, jm_getTransformInfoInterface, []), jm_getName, []))), this, "view()"]))], []),
            ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

