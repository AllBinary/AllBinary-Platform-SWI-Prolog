% Generated Code Do Not Modify

jclass('JcUsersValidationView', 'JcUsersView', ['JcValidationComponentInterface'], [f_logUtil_UsersValidationView = null], [], 'views.generic.user', class).

jmethod('JcUsersValidationView', s, jclinit, [],
    [nop,
        do(scall('JcUsersView', jclinit, []))]).

    
jmethod('JcUsersValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUsersValidationView', jinit_JcUsersValidationView, [l_transformInfoInterface], false))]).

jmethod('JcUsersValidationView', i, jinit_JcUsersValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcUsersView', jinit_JcUsersView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_UsersValidationView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_userVector), send(scall('JcUserEntityFactory', jm_getInstance, []), jm_getCustomers, []))]).

    
jmethod('JcUsersValidationView', i, jm_isValid, [],
    [nop,
        try([
            if(cmp(gt, send(fld(this, f_userVector), jm_size, []), 0), [
                ret(true)], [
                ret(false)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_UsersValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcUsersValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            ret("No Users")], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_UsersValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcUsersValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUsersValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcUsersValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcUsersView', jm_getTransformInfoInterface, []))]).

