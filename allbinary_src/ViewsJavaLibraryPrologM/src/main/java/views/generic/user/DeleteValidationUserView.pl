% Generated Code Do Not Modify

jclass('JcDeleteValidationUserView', 'JcUserView', ['JcValidationComponentInterface'], [f_logUtil_DeleteValidationUserView = null, f_userName = null], [], 'views.generic.user', class).

jmethod('JcDeleteValidationUserView', s, jclinit, [],
    [nop,
        do(scall('JcUserView', jclinit, []))]).

    
jmethod('JcDeleteValidationUserView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcDeleteValidationUserView', jinit_JcDeleteValidationUserView, [l_transformInfoInterface], false))]).

jmethod('JcDeleteValidationUserView', i, jinit_JcDeleteValidationUserView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcUserView', jinit_JcUserView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_DeleteValidationUserView), scall('JcLogUtil', jm_getInstance, [])),
        local(l_httpServletRequest, send(send(this, jm_getPageContext, []), jm_getRequest, [])),
        local(l_hashMap, send(new('JcRequestParams', [l_httpServletRequest]), jm_toHashMap, [])),
        set(fld(this, f_userName), send(new('JcUserName', [l_hashMap]), jm_get, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_DeleteValidationUserView), jm_putF, [cat(str("User Name: "), str(fld(this, f_userName))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [])]).

    
jmethod('JcDeleteValidationUserView', i, jm_isValid, [],
    [nop,
        try([
            if(eq(send(scall('JcUserName', jm_getInstance, []), jm_isValid, [fld(this, f_userName)]), true), [
                set(fld(this, f_user), send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [fld(this, f_userName)])),
                if(eq(fld(this, f_user), null), [
                    ret(false)], [])], [
                ret(false)]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_DeleteValidationUserView), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcDeleteValidationUserView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(send(scall('JcUserName', jm_getInstance, []), jm_isValid, [fld(this, f_userName)]), true), [
                set(fld(this, f_user), send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [fld(this, f_userName)])),
                if(eq(fld(this, f_user), null), [
                    do(send(l_stringBuffer, jm_append, ["User does not exist.<br />"]))], [])], [
                do(send(l_stringBuffer, jm_append, ["User Name is not valid.<br />"]))]),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_DeleteValidationUserView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcDeleteValidationUserView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcDeleteValidationUserView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcDeleteValidationUserView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcUserView', jm_getTransformInfoInterface, []))]).

