% Generated Code Do Not Modify

jclass('JcDeleteValidationStoreFrontView', 'JcStoreFrontComponent', ['JcValidationComponentInterface'], [f_logUtil_DeleteValidationStoreFrontView = null], [], 'views.admin.storefront', class).

jmethod('JcDeleteValidationStoreFrontView', s, jclinit, [],
    [nop,
        do(scall('JcStoreFrontComponent', jclinit, []))]).

    
jmethod('JcDeleteValidationStoreFrontView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcDeleteValidationStoreFrontView', jinit_JcDeleteValidationStoreFrontView, [l_transformInfoInterface], false))]).

jmethod('JcDeleteValidationStoreFrontView', i, jinit_JcDeleteValidationStoreFrontView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcStoreFrontComponent', jinit_JcStoreFrontComponent, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_DeleteValidationStoreFrontView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcDeleteValidationStoreFrontView', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            if(eq(send(fld(this, f_newStoreFrontInterface), jm_isNameValid, []), false), [
                set(l_valid, false)], []),
            if(eq(scall('JcStoreFrontFactory', jm_getInstance, [send(fld(this, f_newStoreFrontInterface), jm_getName, [])]), null), [
                set(l_valid, false)], []),
            set(fld(this, f_newStoreFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [send(fld(this, f_newStoreFrontInterface), jm_getName, [])])),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_DeleteValidationStoreFrontView), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcDeleteValidationStoreFrontView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(send(fld(this, f_newStoreFrontInterface), jm_isNameValid, []), false), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_newStoreFrontInterface), jm_nameValidationInfo, [])]))], []),
            if(eq(scall('JcStoreFrontFactory', jm_getInstance, [send(fld(this, f_newStoreFrontInterface), jm_getName, [])]), null), [
                do(send(l_stringBuffer, jm_append, [cat(str(fld(this, f_newStoreFrontInterface)), str(" does not exist.<br>"))]))], []),
            ret("Unkown Error")], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_DeleteValidationStoreFrontView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcDeleteValidationStoreFrontView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcDeleteValidationStoreFrontView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcDeleteValidationStoreFrontView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcStoreFrontComponent', jm_getTransformInfoInterface, []))]).

