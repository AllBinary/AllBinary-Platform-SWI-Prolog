% Generated Code Do Not Modify

jclass('JcEditValidationUserView', 'JcUserView', ['JcValidationComponentInterface'], [f_logUtil_EditValidationUserView = null, f_userName = null], [], 'views.admin.user', class).

jmethod('JcEditValidationUserView', s, jclinit, [],
    [nop,
        do(scall('JcUserView', jclinit, []))]).

    
jmethod('JcEditValidationUserView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditValidationUserView', jinit_JcEditValidationUserView, [l_transformInfoInterface], false))]).

jmethod('JcEditValidationUserView', i, jinit_JcEditValidationUserView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcUserView', jinit_JcUserView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditValidationUserView), scall('JcLogUtil', jm_getInstance, [])),
        local(l_httpServletRequest, send(send(this, jm_getPageContext, []), jm_getRequest, [])),
        local(l_hashMap, send(new('JcRequestParams', [l_httpServletRequest]), jm_toHashMap, [])),
        set(fld(this, f_userName), send(new('JcUserName', [l_hashMap]), jm_get, []))]).

    
jmethod('JcEditValidationUserView', i, jm_isValid, [],
    [nop,
        try([
            if(eq(send(scall('JcUserName', jm_getInstance, []), jm_isValid, [fld(this, f_userName)]), true), [
                set(fld(this, f_user), send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [fld(this, f_userName)])),
                if(eq(fld(this, f_user), null), [
                    ret(false)], [])], [
                ret(false)]),
            ret(send(fld(this, f_user), jm_isValid, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditValidationUserView), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditValidationUserView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(send(scall('JcUserName', jm_getInstance, []), jm_isValid, [fld(this, f_userName)]), true), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationUserView), jm_putF, ["User Name is valid", this, "validationInfo()"]))], []),
                set(fld(this, f_user), send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [fld(this, f_userName)])),
                if(eq(fld(this, f_user), null), [
                    do(send(l_stringBuffer, jm_append, ["User does not exist.<br />"])),
                    ret(send(l_stringBuffer, jm_toString, []))], [])], [
                do(send(l_stringBuffer, jm_append, ["User Name is not valid.<br />"])),
                ret(send(l_stringBuffer, jm_toString, []))]),
            if(eq(send(fld(this, f_user), jm_isValid, []), false), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_EditValidationUserView), jm_putF, ["User exists but is invalid - Probably manually modified", this, "validationInfo()"]))], []),
                do(send(l_stringBuffer, jm_append, ["User data is not valid - Please call administrator.<br />"])),
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_user), jm_validationInfo, [])]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditValidationUserView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcEditValidationUserView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditValidationUserView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditValidationUserView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcUserView', jm_getTransformInfoInterface, []))]).

