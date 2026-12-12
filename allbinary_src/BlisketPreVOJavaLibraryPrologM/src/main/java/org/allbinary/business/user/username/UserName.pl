% Generated Code Do Not Modify

jclass('JcUserName', 'JObject', [], [f_logUtil = null, f_userName = null], ['instance' = null], 'org.allbinary.business.user.username', class).

jmethod('JcUserName', s, jclinit, [],
    [nop,
        set(sf('JcUserName', 'instance'), new('JcUserName', []))]).

    
jmethod('JcUserName', s, jm_getInstance, [],
    [nop,
        ret(sf('JcUserName', 'instance'))]).

    
jmethod('JcUserName', s, jnew, [],
    [ret(alloc('JcUserName', jinit_JcUserName, [], false))]).

jmethod('JcUserName', i, jinit_JcUserName, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcUserName', s, jnew, [l_hashMap],
    [ret(alloc('JcUserName', jinit_JcUserName, [l_hashMap], false))]).

jmethod('JcUserName', i, jinit_JcUserName, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_userName), send(l_hashMap, jm_get, [sf('JcUserData', 'USERNAME')]))]).

    
jmethod('JcUserName', i, jm_isValid, [],
    [nop,
        try([
            ret(send(this, jm_isValid, [fld(this, f_userName)]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, "isUserNameValid()", l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcUserName', i, jm_get, [],
    [nop,
        ret(fld(this, f_userName))]).

    
jmethod('JcUserName', i, jm_isValid, [l_aUserName],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_booleanFactory, scall('JcBooleanFactory', jm_getInstance, [])),
            local(l_valid, fld(l_booleanFactory, f_TRUE)),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VALIDATION)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("UserName: "), str(l_aUserName)), this, fld(l_commonStrings, f_IS_VALID)]))], []),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [l_aUserName, 5, sf('JcUserData', 'MAXLEN')])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VALIDATION)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["UserName is invalid", this, fld(l_commonStrings, f_IS_VALID)]))], []),
                set(l_valid, fld(l_booleanFactory, f_FALSE))], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(l_commonStrings, f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcUserName', s, jm_getValidationInfo, [l_aUserName],
    [nop,
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [l_aUserName, 5, sf('JcUserData', 'MAXLEN')])), [
            ret("Please enter a User Name with more than 5 characters.<br/>")], []),
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

