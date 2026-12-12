% Generated Code Do Not Modify

jclass('JcPassword', 'JObject', [], [f_logUtil = null, f_password = null], [], 'org.allbinary.business.user.password', class).

jmethod('JcPassword', s, jclinit, [],
    [nop]).

    
jmethod('JcPassword', s, jnew, [l_password],
    [ret(alloc('JcPassword', jinit_JcPassword, [l_password], false))]).

jmethod('JcPassword', i, jinit_JcPassword, [l_password],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_password), l_password)]).

    
jmethod('JcPassword', i, jm_set, [l_value],
    [nop,
        set(fld(this, f_password), l_value)]).

    
jmethod('JcPassword', i, jm_get, [],
    [nop,
        ret(fld(this, f_password))]).

    
jmethod('JcPassword', i, jm_isValid, [],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_valid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VALIDATION)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("Password: "), str(fld(this, f_password))), this, fld(l_commonStrings, f_IS_VALID)]))], []),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [fld(this, f_password), 6, sf('JcUserData', 'MAXLEN')])), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VALIDATION)]), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Password is invalid", this, fld(l_commonStrings, f_IS_VALID)]))], []),
                set(l_valid, false)], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VALIDATIONERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", "Password", fld(l_commonStrings, f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcPassword', i, jm_getValidationInfo, [],
    [nop,
        if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [fld(this, f_password), 6, sf('JcUserData', 'MAXLEN')])), [
            ret("Please enter a Password with more than 6 characters.<br />")], []),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        ret(fld(l_stringUtil, f_EMPTY_STRING))]).

    
jmethod('JcPassword', i, jm_toVector, [l_secret],
    [nop,
        set(fld(this, f_password), send(scall('JcStringUtil', jm_getInstance, []), jm_getNonNull, [fld(this, f_password)])),
        local(l_random, send(new('JcRandom', []), jm_nextInt, [sf('JcSuperCrypt', 'KEYMAX')])),
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [send(l_random, jm_toString, [])])),
        do(send(l_vector, jm_add, [l_secret])),
        do(send(l_vector, jm_add, [send(new('JcSuperCrypt', [l_random]), jm_encrypt, [fld(this, f_password)])])),
        ret(l_vector)]).

    
jmethod('JcPassword', i, jm_toHashMap, [l_secret],
    [nop,
        set(fld(this, f_password), send(scall('JcStringUtil', jm_getInstance, []), jm_getNonNull, [fld(this, f_password)])),
        local(l_values, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_random, send(new('JcRandom', []), jm_nextInt, [sf('JcSuperCrypt', 'KEYMAX')])),
        do(send(l_values, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_ENCRYPTION), send(l_random, jm_toString, [])])),
        do(send(l_values, jm_put, [sf('JcUserData', 'SECRET'), l_secret])),
        do(send(l_values, jm_put, [sf('JcUserData', 'PASSWORD'), send(new('JcSuperCrypt', [l_random]), jm_encrypt, [fld(this, f_password)])])),
        ret(l_values)]).

