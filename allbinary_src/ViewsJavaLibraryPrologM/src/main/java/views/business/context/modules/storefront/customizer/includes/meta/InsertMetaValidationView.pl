% Generated Code Do Not Modify

jclass('JcInsertMetaValidationView', 'JcMetaView', ['JcValidationComponentInterface'], [f_logUtil_InsertMetaValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.meta', class).

jmethod('JcInsertMetaValidationView', s, jclinit, [],
    [nop,
        do(scall('JcMetaView', jclinit, []))]).

    
jmethod('JcInsertMetaValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInsertMetaValidationView', jinit_JcInsertMetaValidationView, [l_transformInfoInterface], false))]).

jmethod('JcInsertMetaValidationView', i, jinit_JcInsertMetaValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcMetaView', jinit_JcMetaView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InsertMetaValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcInsertMetaValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertMetaValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), this])),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertMetaValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInsertMetaValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertMetaValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcInsertMetaValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertMetaValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcInsertMetaValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcMetaView', jm_getTransformInfoInterface, []))]).

