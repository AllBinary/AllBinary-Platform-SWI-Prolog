% Generated Code Do Not Modify

jclass('JcUpdateValidationUserView', 'JcHttpStoreComponentView', ['JcValidationComponentInterface'], [f_logUtil_UpdateValidationUserView = null, f_user = null], [], 'views.generic.user', class).

jmethod('JcUpdateValidationUserView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcUpdateValidationUserView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUpdateValidationUserView', jinit_JcUpdateValidationUserView, [l_transformInfoInterface], false))]).

jmethod('JcUpdateValidationUserView', i, jinit_JcUpdateValidationUserView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_UpdateValidationUserView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_user), scall('JcNewUserFactory', jm_getInstance, [l_transformInfoInterface]))]).

    
jmethod('JcUpdateValidationUserView', i, jm_isValid, [],
    [nop,
        try([
            if(eq(send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [send(fld(this, f_user), jm_getUserName, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_UpdateValidationUserView), jm_putF, ["User does not exist", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            if(eq(send(fld(this, f_user), jm_isValid, []), false), [
                ret(false)], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_UpdateValidationUserView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcUpdateValidationUserView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [send(fld(this, f_user), jm_getUserName, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_UpdateValidationUserView), jm_putF, ["User does not exist", this, "validationInfo()"]))], []),
                do(send(l_stringBuffer, jm_append, ["Unable to update user that does not exist.<br />"]))], []),
            if(eq(send(fld(this, f_user), jm_isValid, []), false), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_user), jm_validationInfo, [])]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_UpdateValidationUserView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcUpdateValidationUserView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateValidationUserView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateValidationUserView', i, jm_view, [],
    [nop,
        ret(send(scall('JcValidationOnlyTempUtil', jm_getInstance, []), jm_view, [this]))]).

    
jmethod('JcUpdateValidationUserView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcHttpStoreComponentView', jm_getTransformInfoInterface, []))]).

