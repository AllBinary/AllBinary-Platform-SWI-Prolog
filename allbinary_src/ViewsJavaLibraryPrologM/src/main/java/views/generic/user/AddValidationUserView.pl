% Generated Code Do Not Modify

jclass('JcAddValidationUserView', 'JcHttpStoreComponentView', ['JcValidationComponentInterface'], [f_logUtil_AddValidationUserView = null, f_user = null], [], 'views.generic.user', class).

jmethod('JcAddValidationUserView', s, jclinit, [],
    [nop,
        do(scall('JcHttpStoreComponentView', jclinit, []))]).

    
jmethod('JcAddValidationUserView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAddValidationUserView', jinit_JcAddValidationUserView, [l_transformInfoInterface], false))]).

jmethod('JcAddValidationUserView', i, jinit_JcAddValidationUserView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpStoreComponentView', jinit_JcHttpStoreComponentView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_AddValidationUserView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_user), scall('JcNewUserFactory', jm_getInstance, [l_transformInfoInterface]))]).

    
jmethod('JcAddValidationUserView', i, jm_isValid, [],
    [nop,
        try([
            if(ne(send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [send(fld(this, f_user), jm_getUserName, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddValidationUserView), jm_putF, ["User already in existance.", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
                ret(false)], []),
            if(eq(send(fld(this, f_user), jm_isValid, []), false), [
                ret(false)], []),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddValidationUserView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAddValidationUserView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(ne(send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getUser, [send(fld(this, f_user), jm_getUserName, [])]), null), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                    do(send(fld(this, f_logUtil_AddValidationUserView), jm_putF, ["User already exists", this, "validationInfo()"]))], []),
                do(send(l_stringBuffer, jm_append, ["The User Name you selected is already in use.<br/>  Please select another User Name.<br />"]))], []),
            if(eq(send(fld(this, f_user), jm_isValid, []), false), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_user), jm_validationInfo, [])]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddValidationUserView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcAddValidationUserView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcAddValidationUserView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcAddValidationUserView', i, jm_view, [],
    [nop,
        ret(send(scall('JcValidationOnlyTempUtil', jm_getInstance, []), jm_view, [this]))]).

    
jmethod('JcAddValidationUserView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcHttpStoreComponentView', jm_getTransformInfoInterface, []))]).

