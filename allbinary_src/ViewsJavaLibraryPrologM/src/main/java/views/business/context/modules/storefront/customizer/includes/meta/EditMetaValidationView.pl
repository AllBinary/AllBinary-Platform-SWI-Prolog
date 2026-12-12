% Generated Code Do Not Modify

jclass('JcEditMetaValidationView', 'JcMetaView', ['JcValidationComponentInterface'], [f_logUtil_EditMetaValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.meta', class).

jmethod('JcEditMetaValidationView', s, jclinit, [],
    [nop,
        do(scall('JcMetaView', jclinit, []))]).

    
jmethod('JcEditMetaValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditMetaValidationView', jinit_JcEditMetaValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditMetaValidationView', i, jinit_JcEditMetaValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcMetaView', jinit_JcMetaView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditMetaValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEditMetaValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditMetaValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditMetaValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditMetaValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcEditMetaValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditMetaValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditMetaValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcMetaView', jm_getTransformInfoInterface, []))]).

