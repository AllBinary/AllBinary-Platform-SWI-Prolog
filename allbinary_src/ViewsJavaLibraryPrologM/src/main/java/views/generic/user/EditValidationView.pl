% Generated Code Do Not Modify

jclass('JcEditValidationView', 'JcUserView', ['JcValidationComponentInterface'], [f_logUtil_EditValidationView = null], [], 'views.generic.user', class).

jmethod('JcEditValidationView', s, jclinit, [],
    [nop,
        do(scall('JcUserView', jclinit, []))]).

    
jmethod('JcEditValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditValidationView', jinit_JcEditValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditValidationView', i, jinit_JcEditValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcUserView', jinit_JcUserView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEditValidationView', i, jm_isValid, [],
    [nop,
        try([
            if(eq(send(scall('JcUserName', jm_getInstance, []), jm_isValid, [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])]), false), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationView), jm_putF, ["Failed to validate username", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            set(fld(this, f_user), send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])])),
            if(eq(fld(this, f_user), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationView), jm_putF, ["User does not exist", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            if(eq(send(fld(this, f_user), jm_isValid, []), false), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationView), jm_putF, ["User exists but is invalid - Probably manually modified", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(send(scall('JcUserName', jm_getInstance, []), jm_isValid, [send(send(this, jm_getWeblisketSession, []), jm_getUserName, [])]), false), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationView), jm_putF, ["Failed to validate username", this, "validationInfo()"]))], []),
                do(send(l_stringBuffer, jm_append, ["Session User Name is not valid - Your session data has been logged!"]))], []),
            if(eq(fld(this, f_user), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationView), jm_putF, ["User does not exist", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                do(send(l_stringBuffer, jm_append, ["User profile does not exist - Your session data has been logged!"]))], []),
            if(eq(send(fld(this, f_user), jm_isValid, []), false), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationView), jm_putF, ["User exists but is invalid - Probably manually modified", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_user), jm_validationInfo, [])]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcEditValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcUserView', jm_getTransformInfoInterface, []))]).

