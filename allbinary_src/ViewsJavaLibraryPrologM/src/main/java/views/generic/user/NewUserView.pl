% Generated Code Do Not Modify

jclass('JcNewUserView', 'JcUserView', ['JcValidationComponentInterface'], [f_logUtil_NewUserView = null], [], 'views.generic.user', class).

jmethod('JcNewUserView', s, jclinit, [],
    [nop,
        do(scall('JcUserView', jclinit, []))]).

    
jmethod('JcNewUserView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewUserView', jinit_JcNewUserView, [l_transformInfoInterface], false))]).

jmethod('JcNewUserView', i, jinit_JcNewUserView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcUserView', jinit_JcUserView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_NewUserView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_user), scall('JcNewUserFactory', jm_getInstance, []))]).

    
jmethod('JcNewUserView', i, jm_isValid, [],
    [nop,
        try([
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewUserView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcNewUserView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Please Contact Administrator"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewUserView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcNewUserView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewUserView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewUserView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcUserView', jm_getTransformInfoInterface, []))]).

